// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get changeTheme => 'Changer la couleur du thème';

  @override
  String get feedback => 'Commentaires et suggestions';

  @override
  String get changeLanguage => 'Changer la langue';

  @override
  String get allFriendsTitle => 'Tous les amis';

  @override
  String get noFriendsMessage => 'Vous n\'avez pas encore d\'amis.';

  @override
  String get unknownCharacter => 'Personnage inconnu';

  @override
  String errorLoadingFriends(String error) {
    return 'Une erreur s\'est produite lors du chargement de la liste d\'amis : $error';
  }

  @override
  String get tagGentle => 'Doux';

  @override
  String get tagCheerful => 'Joyeux';

  @override
  String get tagLively => 'Vif';

  @override
  String get tagMischievous => 'Esprit malicieux';

  @override
  String get tagRichYoungLady => 'Jeune fille riche';

  @override
  String get tagRichYoungMaster => 'Jeune homme riche';

  @override
  String get tagWealthyFamily => 'Famille riche';

  @override
  String get tagScheming => 'Intrigant';

  @override
  String get tagPossessive => 'Possessif';

  @override
  String get tagParanoid => 'Paranoïaque';

  @override
  String get tagPersistent => 'Persistant';

  @override
  String get tagUncle => 'Oncle';

  @override
  String get tagAuntie => 'Tante';

  @override
  String get tagSeniorSister => 'Sœur aînée';

  @override
  String get tagJuniorBrother => 'Frère cadet';

  @override
  String get tagHandsome => 'Beau';

  @override
  String get tagStunning => 'Éblouissant';

  @override
  String get tagContrast => 'Contraste';

  @override
  String get tagFlirty => 'Flirt';

  @override
  String get tagAgeGap => 'Différence d\'âge';

  @override
  String get userNotFoundError => 'Utilisateur introuvable';

  @override
  String get imageDataMismatchError =>
      'Les données de l\'image sont incohérentes, veuillez sélectionner l\'image à nouveau.';

  @override
  String get createCharacterTitle => 'Créer un personnage';

  @override
  String get charAlbumTitle =>
      'Album du personnage (la première image est l\'avatar principal)';

  @override
  String get charNameLabel => 'Nom du personnage:';

  @override
  String get charDescSection => 'Description du personnage:';

  @override
  String get charAgeLabel => 'Âge:';

  @override
  String get charJobLabel => 'Profession:';

  @override
  String get charBirthdayLabel => 'Anniversaire:(MMDD)';

  @override
  String get charGenderLabel => 'Genre ';

  @override
  String get genderNotSelected => 'Non sélectionné';

  @override
  String get genderMale => 'Homme';

  @override
  String get genderFemale => 'Femme';

  @override
  String get genderOther => 'Autre';

  @override
  String get charHeightLabel => 'Taille:(cm)';

  @override
  String get charAppearanceLabel => 'Description de l\'apparence:';

  @override
  String get charPersonalityTagsSection => 'Tags de personnalité';

  @override
  String get charOtherPersonalityTagsHint => 'Autres tags de personnalité...';

  @override
  String get otherSectionTitle => 'Autre';

  @override
  String get charLikesLabel =>
      'Ce qui est aimé:(par exemple : gâteau aux fraises, chats, jours de pluie)';

  @override
  String get charDislikesLabel =>
      'Ce qui est détesté:(par exemple : la courge amère, les endroits bruyants)';

  @override
  String get charSecretsLabel =>
      'Petits secrets inconnus: (par exemple : est en fait un as de la boussole)';

  @override
  String get charMannerismsSection => 'Manières et gestes';

  @override
  String get charToneLabel =>
      'Ton et style de parole: (par exemple : froid avec les étrangers)';

  @override
  String get charDialogueExampleLabel =>
      'Exemple de dialogue: (Joueur : Tu es vraiment gentil ! Personnage : ...Oh.)';

  @override
  String get charBackgroundSection => 'Contexte du personnage:';

  @override
  String get charBackgroundHint =>
      'Entrez l\'histoire de fond du personnage (max 2500 mots)';

  @override
  String get charStoryStartSection => 'Début de l\'histoire:';

  @override
  String get charStoryStartHint =>
      'Entrez l\'intrigue du personnage (max 2500 mots)';

  @override
  String get charStorySummaryLabel =>
      'Résumé de l\'histoire (max 50 mots, sera affiché sur la carte de rencontre)';

  @override
  String get charExtraInfoSection =>
      'Informations supplémentaires sur le personnage:';

  @override
  String get charExtraInfoHint => 'Entrez le contenu supplémentaire...';

  @override
  String get charPublicToggleLabel =>
      'Rendre public pour que d\'autres joueurs puissent y jouer ?';

  @override
  String get yes => 'Oui';

  @override
  String get no => 'Non';

  @override
  String get createButton => 'Créer';

  @override
  String get saveButton => 'Sauvegarder';

  @override
  String get cancelButton => 'Annuler';

  @override
  String get exitCreationTitle =>
      'Vous allez quitter l\'écran de création de personnage';

  @override
  String get saveDraftPrompt => 'Faut-il sauvegarder comme brouillon ?';

  @override
  String get draftNeeded => 'Oui';

  @override
  String get draftNotNeeded => 'Non';

  @override
  String get editExtraInfoTitle => 'Modifier le contenu supplémentaire';

  @override
  String get nameAndAvatarError =>
      'Veuillez remplir le nom du personnage et télécharger au moins un avatar !';

  @override
  String get savingStatus => 'Sauvegarde en cours...';

  @override
  String get uploadingImagesStatus => 'Téléchargement des images...';

  @override
  String get maxImagesError =>
      'Vous pouvez télécharger un maximum de 10 images.';

  @override
  String get uploadingImagesStatusShort => 'Traitement des images en cours...';

  @override
  String get savingCharacterData => 'Sauvegarde des données du personnage...';

  @override
  String characterCreatedSuccess(String charName) {
    return 'Personnage \"$charName\" créé !';
  }

  @override
  String get uploadImageTimeoutError =>
      'Échec de la création du personnage : le téléchargement de l\'image a expiré, veuillez vérifier votre connexion Internet.';

  @override
  String createCharacterGenericError(String error) {
    return 'Échec de la création du personnage : $error';
  }

  @override
  String get settingsSectionAppearance => 'Apparence et Contenu';

  @override
  String get settingsSectionAccount => 'Gestion du Compte et du Contenu';

  @override
  String get settingsSectionAbout => 'À Propos de Nous';

  @override
  String get accountManagement => 'Gestion du compte';

  @override
  String get userId => 'ID :';

  @override
  String get authMethodGoogle => 'Google';

  @override
  String get authMethodUnknown => 'Inconnu';

  @override
  String get userIdCopied =>
      'L\'ID utilisateur a été copié dans le presse-papiers';

  @override
  String get characterManagement => 'Gestion des personnages';

  @override
  String get viewBlockedCharacters => 'Afficher les personnages bloqués';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get termsOfService => 'Conditions d\'utilisation';

  @override
  String get logoutButton => 'Déconnexion';

  @override
  String get logoutDialogTitle => 'Voulez-vous vous déconnecter ?(´;ω;`)';

  @override
  String get logoutDialogActionCancel => 'J\'ai fait une erreur';

  @override
  String get logoutDialogActionConfirm => 'Confirmer';

  @override
  String get logoutSuccessSnackbar =>
      'D\'accord ! Je vous attends de retour(´∀` )';

  @override
  String get deleteAccountButton => 'Supprimer le compte';

  @override
  String get deleteAccountDialogTitle =>
      'Êtes-vous sûr de vouloir supprimer ce compte ?இдஇ';

  @override
  String get deleteAccountDialogContent =>
      'Cette action est irréversible, toutes les données seront définitivement supprimées !';

  @override
  String get deleteAccountDialogActionCancel =>
      'Non, je ne veux pas le supprimer';

  @override
  String get deleteAccountDialogActionConfirm => 'Confirmer';

  @override
  String get deleteAccountSuccessSnackbar =>
      'Le compte a été supprimé avec succès.';

  @override
  String get appDisclaimer =>
      'Les personnages et les scènes du jeu sont purement fictifs. Veuillez ne pas les transposer dans la réalité !';

  @override
  String appVersion(String version) {
    return 'Version de l\'application: $version';
  }

  @override
  String get dialogTitleHint => 'Astuce';

  @override
  String get completeProfilePrompt =>
      'Veuillez d\'abord modifier votre profil pour compléter vos informations !';

  @override
  String get goToEdit => 'Aller à la modification';

  @override
  String get later => 'Plus tard';

  @override
  String chattingWith(String friendName) {
    return 'Discuter avec $friendName';
  }

  @override
  String chatContentWith(String friendName) {
    return 'Contenu du chat avec $friendName';
  }

  @override
  String get chatInputHint => 'Entrez un message...';

  @override
  String get characterNotFoundError => 'Données du personnage introuvables';

  @override
  String errorLoadingCharacterDetails(String errorDetails) {
    return 'Échec du chargement des détails du personnage : $errorDetails';
  }

  @override
  String get charInitialRelationshipLabel => 'Relation initiale';

  @override
  String get relationship_childhood_friend => 'Amis d\'enfance';

  @override
  String get relationship_senior_junior => 'Élèves plus âgés/plus jeunes';

  @override
  String get relationship_bickering_couple => 'Couple qui se taquine';

  @override
  String get relationship_colleagues => 'Collègues de travail';

  @override
  String get relationship_other => 'Autre (veuillez saisir manuellement)';

  @override
  String get chatModeDaily => 'Mode Quotidien';

  @override
  String get chatModeStory => 'Mode Histoire';

  @override
  String get chatModeImmersive => 'Mode Immersif';

  @override
  String get chatModeGemini => 'Compagnon de Vie';

  @override
  String get announcement_new => 'Nouvelle Annonce';

  @override
  String get mail_notification =>
      'Une nouvelle Lettre du Temps est arrivée ! Allez consulter le Parchemin maintenant !';

  @override
  String get customer_service_reply => 'Réponse du Service Client';

  @override
  String get system_announcement => 'Annonce Système';

  @override
  String get empty_announcement => 'Aucune annonce pour le moment.';

  @override
  String get untitled => 'Sans titre';

  @override
  String get no_content => 'Aucun contenu';

  @override
  String get privacy_policy_title =>
      'Politique de Confidentialité de Lianlian Shiguang';

  @override
  String get privacy_policy_date => 'Dernière mise à jour : 10 avril 2026';

  @override
  String get privacy_policy_body =>
      'Politique de Confidentialité de \"Lianlian Shiguang\"\nDernière mise à jour : 10 avril 2026\n\nBienvenue sur \"Lianlian Shiguang\" (ci-après \"le Service\"). Nous accordons une grande importance à votre vie privée. Cette politique détaille la collecte et l\'utilisation de vos données.\n\n1. Informations de compte :\nConnexion tierce : Via Google, Facebook ou Apple, nous collectons votre Firebase UID, e-mail et pseudonyme.\nE-mail : Votre mot de passe est crypté via Firebase, inaccessible à l\'équipe de développement.\n\nInteraction : Nous stockons vos dialogues avec l\'IA pour assurer une mémoire continue aux personnages.\nAppareil : Modèle, version du système et identifiant unique pour l\'optimisation.\n\n2. Utilisation :\nOptimisation de l\'IA, gestion des transactions (points) et protection contre les cyberattaques.\n\n3. Partenaires :\nGoogle Cloud / Firebase, OpenRouter, xAI, Meta. Nous ne vendons pas vos dialogues à des annonceurs.\n\n4. Suppression :\nDonnées stockées sur le cloud. Demande de suppression définitive de compte possible à tout moment.';

  @override
  String get terms_title => 'Conditions d\'utilisation';

  @override
  String get terms_date => 'Dernière mise à jour : 10 avril 2026';

  @override
  String get terms_body =>
      'Conditions d\'Utilisation de \"Lianlian Shiguang\"\nDernière mise à jour : 10 avril 2026\n\nL\'utilisation du Service implique l\'acceptation des termes suivants :\n\n1. Nature du Service :\nRéponses générées par IA. Les propos ne reflètent pas l\'opinion des développeurs. Risque de contenu fictionnel ou inexact.\n\n2. Points Virtuels :\nBiens virtuels non remboursables après consommation (histoires, appels, cadeaux).\n\n3. Comportement :\nInterdiction de générer du contenu violent ou illégal. Interdiction de détourner les données du système.\n\n4. Propriété Intellectuelle :\nLes personnages (ex: Cheng An) et scripts appartiennent à l\'équipe. Les ressources tierces (Google, Apple) sont utilisées sous licence.\n\n5. Résiliation :\nSuspension de compte possible en cas de violation des règles.';

  @override
  String get login_required => 'Veuillez vous connecter d\'abord';

  @override
  String get cloud_character_mgmt => 'Gestion des personnages cloud';

  @override
  String get connection_error => 'Erreur de connexion';

  @override
  String get no_characters_met =>
      'Vous n\'avez encore rencontré aucun personnage !';

  @override
  String get status_paused => 'État : Contact suspendu';

  @override
  String get status_in_progress => 'État : En cours';

  @override
  String get unblock => 'Débloquer';

  @override
  String get block => 'Bloquer';

  @override
  String get confirm_block_title => 'Confirmer le blocage ?';

  @override
  String block_warning_msg(String charName) {
    return 'Après le blocage, vous ne recevrez temporairement plus de messages de $charName.';
  }

  @override
  String get think_again => 'Réfléchir encore';

  @override
  String get confirm_block_btn => 'Confirmer le blocage';

  @override
  String get no_char_info =>
      'Pas encore d\'infos détaillées pour ce personnage...';

  @override
  String get private_mailbox => 'Boîte aux lettres privée';

  @override
  String get user_info_not_found => 'Infos utilisateur introuvables';

  @override
  String get load_failed => 'Échec du chargement, réessayez plus tard';

  @override
  String get empty_mailbox => 'La boîte aux lettres est vide~';

  @override
  String get system_notification => 'Notification système';

  @override
  String get interaction_records => 'Historique d\'interaction';

  @override
  String get liked_content => 'Contenus aimés';

  @override
  String get my_favorites => 'Mes favoris';

  @override
  String get login_to_view_records => 'Connectez-vous pour voir l\'historique';

  @override
  String get no_likes_yet => 'Vous n\'avez encore aimé aucun post !';

  @override
  String get empty_favorites => 'Favoris vides, allez explorer le hall !';

  @override
  String get theme_sakura_pink => 'Rose Sakura';

  @override
  String get theme_ocean_blue => 'Bleu Océan';

  @override
  String get theme_sunset_orange => 'Orange Crépuscule';

  @override
  String get theme_mint_forest => 'Forêt Menthe';

  @override
  String get theme_midnight => 'Mode Minuit';

  @override
  String get change_atmosphere => 'Changer d\'ambiance';

  @override
  String get custom_color => 'Couleur personnalisée';

  @override
  String get custom_color_desc => 'Créez votre propre ambiance';

  @override
  String get cancel => 'Annuler';

  @override
  String get confirm => 'Confirmer';

  @override
  String get confirm_delete_title => 'Confirmer la suppression';

  @override
  String get confirm_delete_memory_msg =>
      'Êtes-vous sûre de vouloir qu\'il oublie cela ? Cette action est irréversible.';

  @override
  String get delete_btn => 'Supprimer';

  @override
  String get memory_erased_msg => 'Cette mémoire a été effacée.';

  @override
  String get delete_failed_msg => 'Échec de la suppression';

  @override
  String get edit_memory_title => 'Modifier le souvenir';

  @override
  String get modify_memory_hint => 'Modifier cette mémoire...';

  @override
  String get memory_re_recorded_msg => 'Mémoire réenregistrée';

  @override
  String get update_failed_msg => 'Échec de la mise à jour';

  @override
  String get update_favorite_failed_msg =>
      'Échec de la mise à jour des favoris';

  @override
  String char_notebook_title(String charName) {
    return 'Carnet de $charName';
  }

  @override
  String get error_loading_memory => 'Erreur lors du chargement de la mémoire';

  @override
  String get empty_notebook_msg =>
      'Le carnet est vide...\nAllez discuter pour qu\'il puisse noter tout ce qui vous concerne !';

  @override
  String get date_format_text => 'd MMM yyyy';

  @override
  String get remove_special_focus => 'Retirer des favoris';

  @override
  String get mark_special_focus => 'Marquer comme favori spécial';

  @override
  String get edit_btn => 'Modifier';

  @override
  String get load_gallery_failed => 'Échec du chargement de la galerie';

  @override
  String get traditional_chinese => 'Chinois traditionnel';

  @override
  String get all => 'Tout';

  @override
  String get official_recommendation => 'Recommandation officielle';

  @override
  String get my_exclusive => 'Mon exclusivité';

  @override
  String encounter_count(int count) {
    return '$count rencontres';
  }

  @override
  String get official => 'Officiel';

  @override
  String get private => 'Privé';

  @override
  String get first_encounter => 'Première rencontre';

  @override
  String char_exclusive_memory(String charName) {
    return 'Souvenir exclusif de $charName';
  }

  @override
  String affection_required_to_unlock(int affectionLevel) {
    return 'L\'affection doit atteindre $affectionLevel pour débloquer ce souvenir !';
  }

  @override
  String get affection => 'Affection';

  @override
  String get unlock => 'Débloquer';

  @override
  String get change_chat_bg => 'Changer le fond du chat';

  @override
  String confirm_change_chat_bg(String cgDesc, String charName) {
    return 'Définir \"$cgDesc\" comme fond de chat avec $charName ?';
  }

  @override
  String bg_changed_to(String cgDesc) {
    return 'Fond changé pour \"$cgDesc\"';
  }

  @override
  String get confirm_change => 'Confirmer';

  @override
  String get empty_treasure_box =>
      'La boîte à trésors est vide...\nAllez discuter pour trouver des secrets cachés !';

  @override
  String get unknown_story => 'Histoire inconnue';

  @override
  String get open_this_memory => 'Ouvrir ce souvenir';

  @override
  String get open_exclusive_story => 'Ouvrir l\'histoire exclusive';

  @override
  String confirm_use_egg(String eggTitle) {
    return 'Expérimenter \"$eggTitle\" maintenant ?\n\n(Cet objet est à usage unique et lancera automatiquement l\'histoire)';
  }

  @override
  String get wait_a_bit => 'Attendre';

  @override
  String guiding_into_story(String eggTitle) {
    return 'Guidage vers l\'histoire...';
  }

  @override
  String get use_now => 'Utiliser maintenant';

  @override
  String playback_failed_status(String statusCode) {
    return 'Échec de lecture, code : $statusCode';
  }

  @override
  String get playback_error => 'Erreur de lecture';

  @override
  String get unknown_contact => 'Contact inconnu';

  @override
  String call_memory_with(String charName) {
    return 'Souvenir d\'appel avec $charName';
  }

  @override
  String unlock_affection_requirement(int affection) {
    return 'Débloqué avec l\'affection $affection';
  }

  @override
  String get no_call_record =>
      'Il ne semble y avoir aucun enregistrement de cette conversation...';

  @override
  String get me => 'Moi';

  @override
  String get playing => 'En cours de lecture...';

  @override
  String get listen => 'Écouter';

  @override
  String get no_exclusive_voice =>
      'Ce personnage n\'a pas encore de voix exclusive !';

  @override
  String get voice_download_success =>
      ' Données vocales téléchargées avec succès, préparation de la lecture...';

  @override
  String get onboarding_invitation => '— Invitation du Temps —';

  @override
  String get onboarding_welcome => 'Bienvenue dans Lian Lian Shi Guang';

  @override
  String get onboarding_quote =>
      '« Toute rencontre est de longues retrouvailles. »';

  @override
  String get onboarding_gift_title =>
      'Cadeau de première rencontre : 50 Fleurs';

  @override
  String get onboarding_gift_subtitle =>
      'Ces fleurs vous accompagneront pour commencer votre histoire avec lui.';

  @override
  String get onboarding_start_button => 'Commencez votre voyage dans le temps';

  @override
  String get onboarding_more_info => 'En savoir plus sur l\'histoire';

  @override
  String get legal_agreement_prefix => 'En continuant, vous acceptez nos';

  @override
  String get legal_terms_button => 'Conditions d\'utilisation';

  @override
  String get legal_and => ' et notre ';

  @override
  String get legal_privacy_button => 'Politique de confidentialité';

  @override
  String get call_memory_title => 'Souvenirs d\'Appels';

  @override
  String get please_login_first => 'Veuillez d\'abord vous connecter';

  @override
  String get no_call_memories =>
      'Aucun souvenir d\'appel enregistré pour le moment.\nMaximum de 10 enregistrements possibles.';

  @override
  String call_with_name(String name) {
    return 'Appel avec $name';
  }

  @override
  String call_duration(String time) {
    return 'Durée : $time';
  }

  @override
  String get delete_call_title => 'Supprimer l\'Appel';

  @override
  String delete_call_confirm(String name) {
    return 'Êtes-vous sûre de vouloir supprimer ce souvenir avec $name ?\n(Cette action est irréversible)';
  }

  @override
  String get keep_it => 'Garder';

  @override
  String get confirm_delete => 'Supprimer';

  @override
  String get press_mic_to_speak =>
      'Appuyez sur le micro pour commencer à parler...';

  @override
  String get call_ended => 'Appel terminé';

  @override
  String character_thinking(String name) {
    return '($name réfléchit...)';
  }

  @override
  String character_picking_up(String name) {
    return '($name décroche...)';
  }

  @override
  String get call_interrupted_login =>
      '(Appel interrompu) Veuillez vous connecter d\'abord...';

  @override
  String get silence => '(Silence)';

  @override
  String get bad_signal => '(Signal faible...)';

  @override
  String get static_noise => '(Bruit statique)... on n\'entend pas bien...';

  @override
  String get type_message_hint => 'Tapez un message...';

  @override
  String get draft_saved_success =>
      'Brouillon enregistré en toute sécurité dans le Studio Secret !';

  @override
  String get draft_save_failed =>
      'Échec de l\'enregistrement, veuillez réessayer plus tard';

  @override
  String get draft_save_title => 'Enregistrer le brouillon ?';

  @override
  String get draft_save_content =>
      'Votre travail n\'a pas encore été publié. Voulez-vous d\'abord l\'enregistrer dans le Studio Secret ?';

  @override
  String get not_save => 'Ne pas enregistrer';

  @override
  String get save_draft => 'Enregistrer le brouillon';

  @override
  String confirm_delete_char_content(String name) {
    return 'Êtes-vous sûr de vouloir supprimer le personnage \"$name\" ?\n\nCette action est irréversible !';
  }

  @override
  String get char_deleted => 'Personnage supprimé';

  @override
  String get ok_button => 'D\'accord !';

  @override
  String get cannot_save_title => 'Impossible d\'enregistrer';

  @override
  String get cannot_save_content =>
      'Veuillez remplir le nom du personnage et télécharger au moins un avatar !';

  @override
  String get word_count_exceeded => 'Nombre de mots dépassé';

  @override
  String word_count_error_detail(String field, int limit) {
    return 'Le champ « $field » a dépassé la limite de $limit mots. Veuillez le raccourcir avant d\'enregistrer.';
  }

  @override
  String get content_missing => 'Contenu manquant';

  @override
  String get content_missing_personality =>
      'Veuillez remplir la « Personnalité détaillée » ! Écrivez au moins 10 mots.';

  @override
  String get content_missing_bg =>
      'La « Présentation du personnage » est trop courte ! Écrivez au moins 20 mots pour expliquer le contexte.';

  @override
  String get content_missing_tone =>
      'Veuillez définir le « Ton et habitudes », sinon il sera facile de sortir du personnage (OOC) !';

  @override
  String get user_not_found => 'Erreur : Utilisateur introuvable';

  @override
  String char_saved_success(String name, String action) {
    return 'Le personnage \"$name\" a été $action !';
  }

  @override
  String save_error_detail(String error) {
    return 'Échec de l\'enregistrement : $error';
  }

  @override
  String get easter_egg_add_title => 'Ajouter un Easter Egg caché';

  @override
  String get easter_egg_edit_title => 'Modifier l\'Easter Egg';

  @override
  String get keyword_label => 'Mot-clé de déclenchement (obligatoire)';

  @override
  String get keyword_hint =>
      'Par ex. : aller au parc d\'attractions, gâteau aux fraises';

  @override
  String get egg_title_label =>
      'Titre de l\'Easter Egg (visible par les joueurs)';

  @override
  String get egg_title_hint => 'Par ex. : Rendez-vous du week-end';

  @override
  String get egg_teaser_label => 'Bref aperçu (visible par les joueurs)';

  @override
  String get egg_teaser_hint => 'Décrivez le début de ce qui va se passer...';

  @override
  String get egg_scene_label => 'Changement de scène forcé (optionnel)';

  @override
  String get egg_scene_hint => 'Par ex. : Parc d\'attractions, Maison hantée';

  @override
  String get egg_prompt_label => 'Instruction de scénario';

  @override
  String get egg_prompt_hint =>
      'Comment jouer cette intrigue.\n(Système : La scène passe au parc d\'attractions, le personnage regarde (Nom du joueur) et sourit...)';

  @override
  String get confirm_button => 'Confirmer';

  @override
  String get keyword_empty_error => 'Le mot-clé ne peut pas être vide';

  @override
  String get voice_custom_title => 'Personnaliser une voix exclusive';

  @override
  String get voice_custom_hint => 'Par ex. : PDG autoritaire, chiot doux...';

  @override
  String get voice_generate_start => 'Commencer la génération';

  @override
  String get voice_bind_first =>
      'Veuillez d\'abord choisir et « lier » une voix exclusive !';

  @override
  String get voice_test_failed =>
      'Échec de l\'écoute : Veuillez cliquer sur « Je te choisis ! » pour lier officiellement la voix avant de faire des ajustements !';

  @override
  String voice_name_default(String name) {
    return 'Voix exclusive de $name';
  }

  @override
  String get voice_description_default =>
      'Il s\'agit d\'une voix unique créée pour un personnage exclusif dans « Lian Lian Shi Guang », sélectionnée et générée par le joueur.';

  @override
  String get voice_bind_failed =>
      'Échec de la liaison de la voix, veuillez vérifier le quota API ou l\'état du réseau';

  @override
  String voice_bind_success(String name) {
    return 'La voix de l\'âme de \"$name\" est officiellement liée !';
  }

  @override
  String get voice_bind_success_draft =>
      'Liaison de la voix réussie ! Vous pouvez maintenant déplacer le curseur pour tester les émotions !';

  @override
  String sync_failed(String error) {
    return 'Échec de la synchronisation, veuillez vérifier le réseau : $error';
  }

  @override
  String edit_character_title(String name) {
    return 'Modifier $name';
  }

  @override
  String get test_mode_tooltip => 'Test complet des fonctionnalités';

  @override
  String get test_mode_notice =>
      'Le mode test déduira des points selon le prix original de chaque mode et ne sera pas comptabilisé dans les souvenirs officiels !';

  @override
  String get delete_character_tooltip => 'Supprimer le personnage';

  @override
  String get tab_basic_story => 'Base et Intrigue';

  @override
  String get tab_voice => 'Voix exclusive';

  @override
  String get tab_relationship => 'Relations sociales';

  @override
  String get save_changes_button => 'Enregistrer les modifications';

  @override
  String get section_basic_info => 'Informations de base';

  @override
  String get hint_occupation =>
      'Prend en charge plusieurs identités, séparées par des barres ou des virgules (ex : Étudiant/Hacker)';

  @override
  String get hint_appearance =>
      'Par ex. : longs cheveux argentés, yeux ambrés, porte toujours une blouse blanche...';

  @override
  String get section_story_identity => 'Intrigue et votre identité';

  @override
  String get story_identity_desc =>
      'Définissez l\'ouverture de l\'histoire et vos paramètres spéciaux dans cette sauvegarde';

  @override
  String get advanced_writing_tips_title => 'Conseils d\'écriture avancés :\n';

  @override
  String get advanced_writing_tips_1 =>
      'Saisissez dans l\'histoire ou les répliques ';

  @override
  String get advanced_writing_tips_2 => '(Nom du joueur)';

  @override
  String get advanced_writing_tips_3 =>
      ', le système le remplacera automatiquement par le vrai pseudo du joueur pendant le jeu !\n';

  @override
  String get advanced_writing_tips_4 => 'Exemple : « ';

  @override
  String get advanced_writing_tips_5 => '(Nom du joueur)';

  @override
  String get advanced_writing_tips_6 => ', pourquoi es-tu arrivé si tard ? »';

  @override
  String get background_label => 'Contexte et Univers du personnage';

  @override
  String get background_hint =>
      'Décrivez son passé et l\'univers (ex : ville moderne, ABO, apocalypse). Par ex. : C\'est un monde infesté de zombies, et il est le soldat d\'élite qui vous protège...';

  @override
  String get story_summary_label => 'Résumé de l\'histoire en une phrase';

  @override
  String get story_initial_label => 'Histoire de la rencontre initiale';

  @override
  String get story_initial_hint =>
      'Par ex. : Vous poussez la porte et le voyez assis près de la fenêtre. Il se tourne et dit : « (Nom du joueur), viens ici. »...';

  @override
  String get first_line_label => 'Première réplique du personnage';

  @override
  String get first_line_hint => 'Par ex. : (Nom du joueur), tu es enfin là.';

  @override
  String get section_personality_evo =>
      'Évolution de la personnalité et de l\'affection';

  @override
  String get detailed_personality_label => 'Personnalité détaillée';

  @override
  String get detailed_personality_hint =>
      'Décrivez son caractère central. Par ex. : Tsundere, dur à l\'extérieur mais tendre à l\'intérieur. Froid avec les étrangers, ne sourit qu\'au joueur.';

  @override
  String get affection_evo_desc =>
      'L\'IA déterminera quand augmenter l\'affection selon ces paramètres :';

  @override
  String get stage_1_label => 'Étape 1 : Étranger/Méfiance (Lv1)';

  @override
  String get stage_1_hint =>
      'Réaction lors de la première rencontre. Conditions d\'affection (ex : politesse, respect de la vie privée).';

  @override
  String get stage_2_label => 'Étape 2 : Connaissance/Ami (Lv2)';

  @override
  String get stage_2_hint =>
      'Changements une fois familiarisés. Conditions d\'affection (ex : partager des bonbons, parler de chats).';

  @override
  String get stage_3_label => 'Étape 3 : Intime/Amant (Lv3)';

  @override
  String get stage_3_hint =>
      'Réaction après avoir succombé. Sera-t-il jaloux ? Ou boudera-t-il en silence ?';

  @override
  String get social_interaction_label =>
      'Interaction sociale et environnementale';

  @override
  String get social_interaction_hint =>
      'Par ex. : Comment traite-t-il les passants ? Comment réagit-il face à ce qu\'il déteste ?';

  @override
  String get section_habits => 'Goûts et habitudes';

  @override
  String get tone_hint_detail =>
      'Obligatoire. Par ex. : Parle brièvement, aime poser des questions. Son tic de langage est « idiot ». Interdiction d\'utiliser un style de traduction automatique.';

  @override
  String get dialogue_example_hint =>
      'Joueur : Je suis fatigué.\nPersonnage : (Caresse la tête) Sois sage, va te reposer vite.';

  @override
  String get section_easter_eggs => 'Easter Eggs et Intrigues spéciales';

  @override
  String get no_easter_eggs =>
      'Aucun Easter Egg configuré, cliquez sur le bouton ci-dessous pour en ajouter';

  @override
  String get no_scene_change => 'Pas de changement de scène';

  @override
  String get add_easter_egg_button => 'Ajouter un Easter Egg caché';

  @override
  String get other_extra_info => 'Autres informations complémentaires';

  @override
  String get visibility_label => 'Visibilité du personnage';

  @override
  String get visibility_public => 'Public';

  @override
  String get visibility_private => 'Privé';

  @override
  String get section_voice_gen => 'Génération de sa voix exclusive';

  @override
  String get voice_gen_desc =>
      'Saisissez des mots-clés pour lui donner une voix unique au monde !\n(Rappel : si vous n\'êtes pas satisfait, vous pouvez recommencer à tout moment !)';

  @override
  String get voice_generating_status => 'Préparation de la voix en cours...';

  @override
  String get voice_select_prompt =>
      'J\'ai préparé trois types de voix pour vous, veuillez choisir :';

  @override
  String voice_sample_name(int index) {
    return 'Échantillon de voix $index';
  }

  @override
  String get voice_sample_desc =>
      'Cliquez sur la carte pour choisir, cliquez à droite pour écouter';

  @override
  String get voice_preparing => 'La voix est toujours en préparation...';

  @override
  String get voice_retry => 'Abandonner et réessayer';

  @override
  String get voice_confirm_selection => 'Je te choisis !';

  @override
  String get voice_bind_success_banner => 'Voix exclusive liée avec succès !';

  @override
  String get voice_remake => 'Refaire la voix';

  @override
  String get voice_btn_generating =>
      'Génération en cours, veuillez patienter...';

  @override
  String get voice_btn_generate => 'Saisir mots-clés pour générer la voix';

  @override
  String get voice_advanced_tuning => 'Avancé : Ajuster l\'émotion de la voix';

  @override
  String get voice_stability_low => 'Sauvage/Souffle ';

  @override
  String voice_stability_value(String value) {
    return 'Rationalité : $value';
  }

  @override
  String get voice_stability_high => 'Stable/Calme ';

  @override
  String get voice_style_low => 'Froid/Réprimé ';

  @override
  String voice_style_value(String value) {
    return 'Expression dramatique : $value';
  }

  @override
  String get voice_style_high => 'Exagéré/Passionné';

  @override
  String get voice_test_btn_testing => 'Application de l\'émotion...';

  @override
  String get voice_test_btn => 'Écouter l\'émotion actuelle';

  @override
  String get section_social_circle => ' Son cercle social';

  @override
  String get social_circle_desc =>
      'Définissez ses vues sur d\'autres personnages. S\'ils sont mentionnés en chat, il réagira selon ces réglages (ex : jalousie, colère).';

  @override
  String get social_no_drama =>
      'Pas de conflit avec d\'autres personnages masculins pour le moment...';

  @override
  String social_target(String name) {
    return 'Cible : $name';
  }

  @override
  String social_attitude(String attitude) {
    return 'Avis : $attitude';
  }

  @override
  String social_edit_title(String name) {
    return 'Modifier l\'avis sur $name ';
  }

  @override
  String get social_attitude_label => 'Son avis / Son attitude';

  @override
  String get social_attitude_hint =>
      'Par ex. : Le trouve agaçant, mais compte secrètement sur lui...';

  @override
  String get social_save_changes => 'Enregistrer les modifications';

  @override
  String get social_add_title => 'Ajouter une relation ';

  @override
  String get social_select_target => 'Choisir une cible';

  @override
  String get social_thoughts_label => 'Ce qu\'il pense de cette personne...';

  @override
  String get social_thoughts_hint =>
      'Par ex. : Ce pianiste est trop bruyant...';

  @override
  String get social_add_confirm => 'Confirmer l\'ajout';

  @override
  String get gallery_load_failed =>
      'Échec du chargement de l\'image \nVérifiez votre réseau.';

  @override
  String gallery_affection_req(int level) {
    return 'Affection $level';
  }

  @override
  String get gallery_upload_limit => 'Maximum 10 images autorisées';

  @override
  String get gallery_photo_setup => 'Conditions de déblocage de la photo';

  @override
  String get gallery_photo_desc_label => 'Qu\'est-ce que cette photo ?';

  @override
  String get gallery_photo_desc_hint =>
      'Par ex. : Photo en pyjama, photo de rendez-vous';

  @override
  String get gallery_photo_req_label => 'Niveau d\'affection requis ?';

  @override
  String get gallery_photo_req_hint => 'Saisissez un chiffre, 0 pour gratuit';

  @override
  String get gallery_cancel_upload => 'Annuler l\'envoi';

  @override
  String get gallery_confirm_add => 'Confirmer l\'ajout';

  @override
  String get default_photo_desc => 'Photo exclusive';

  @override
  String get draft_photo_desc => 'Photo de brouillon';

  @override
  String get loading_text => 'Chargement...';

  @override
  String get default_unnamed_character => 'Personnage sans nom';

  @override
  String elevenlabs_error(String code) {
    return 'Erreur ElevenLabs : $code';
  }

  @override
  String get voice_sample_script =>
      '(Se racle la gorge) Bonjour. C\'est un test de voix exclusif pour moi. Dans les jours à venir, je serai ici avec toi. Que tu sois heureux ou triste, tu peux tout partager avec moi. Ce rythme et ce timbre de voix te conviennent-ils ? Si tu aimes, fixons cette voix comme ma voix exclusive pour discuter avec toi. J\'attends avec impatience chacun de nos jours à venir.';

  @override
  String get voice_test_script =>
      'Sais-tu vraiment ce que je pense chaque fois que je te regarde ? ... Je ne sais vraiment plus quoi faire de toi.';

  @override
  String get field_background => 'Contexte du personnage';

  @override
  String get field_tone => 'Ton et habitudes';

  @override
  String get field_initial_story => 'Histoire initiale';

  @override
  String get update_action => 'Mettre à jour';

  @override
  String get default_new_player => 'Nouveau joueur';

  @override
  String get translating_status => 'Traduction en cours...';

  @override
  String get translate_profile_btn => 'Traduire le contenu du profil';

  @override
  String translate_failed(String error) {
    return 'Échec de la traduction : $error';
  }

  @override
  String get like_own_char_warning =>
      'Vous ne pouvez pas aimer un personnage que vous avez créé !';

  @override
  String get like_success_msg =>
      'Mention J\'aime envoyée ! Le créateur sera très heureux';

  @override
  String get unlike_success_msg => 'Mention J\'aime retirée';

  @override
  String get like_label => 'J\'aime';

  @override
  String get dislike_label => 'Je n\'aime pas';

  @override
  String get block_char => 'Bloquer ce personnage';

  @override
  String get char_blocked_msg => 'Ce personnage a été bloqué.';

  @override
  String get dislike_dialog_title => 'Vous n\'aimez pas ce personnage ?';

  @override
  String get dislike_dialog_subtitle =>
      'Dites-nous pourquoi en privé, nous allons examiner cela :';

  @override
  String get dislike_hint => 'Paramètres ennuyeux, images inappropriées...';

  @override
  String get dislike_thanks =>
      'Merci pour votre retour ! Nous avons reçu votre message privé.';

  @override
  String get dislike_submit => 'Envoyer discrètement';

  @override
  String get report_title => 'Signaler un commentaire';

  @override
  String get report_subtitle =>
      'Choisissez la raison du signalement :\nNous examinerons le contenu dès que possible.';

  @override
  String get report_opt_1 => 'Contenu pornographique ou violence graphique';

  @override
  String get report_opt_2 =>
      'Diffamation, insultes ou attaques contre le personnage';

  @override
  String get report_opt_3 => 'Discours de haine ou attaques personnelles';

  @override
  String get report_opt_4 => 'Spam ou publicité frauduleuse';

  @override
  String get report_opt_5 => 'Autre contenu inapproprié';

  @override
  String get report_confirm => 'Confirmer le signalement';

  @override
  String get report_success =>
      'Signalement réussi, notification reçue ! Le contenu sera examiné bientôt ';

  @override
  String get report_failed =>
      'Échec du signalement, veuillez vérifier votre connexion.';

  @override
  String get lore_delete_title => 'Avertissement : Effacer la mémoire';

  @override
  String get lore_delete_content =>
      'Une fois effacée, cette mémoire disparaîtra complètement. Êtes-vous sûr de vouloir l\'effacer ?';

  @override
  String get lore_delete_cancel => 'Annuler';

  @override
  String get lore_delete_confirm => 'Confirmer l\'effacement';

  @override
  String get lore_delete_success => 'Fragment de mémoire complètement effacé.';

  @override
  String get lore_add_title => 'Écrire une nouvelle mémoire ';

  @override
  String get lore_edit_title => 'Modifier le fragment de mémoire ';

  @override
  String get lore_title_label => 'Titre de la mémoire';

  @override
  String get lore_title_hint =>
      'Ex : Le jour de pluie de notre première rencontre';

  @override
  String get lore_teaser_label => 'Résumé / Introduction';

  @override
  String get lore_teaser_hint => 'Courte description affichée sur la carte...';

  @override
  String get lore_content_label => 'Contenu complet de la mémoire';

  @override
  String get lore_content_hint =>
      'Écrivez ici l\'histoire détaillée ou le paramétrage...';

  @override
  String get lore_lock_label => 'Sceller cette mémoire';

  @override
  String get lore_lock_desc =>
      'Si coché, seul le créateur pourra la voir ; les joueurs ne pourront pas y accéder';

  @override
  String get lore_empty_error =>
      'Le titre et le contenu ne peuvent pas être vides !';

  @override
  String get lore_add_success => ' Nouvelle mémoire scellée avec succès !';

  @override
  String get lore_publish => 'Publier la mémoire';

  @override
  String get lore_save_edit => 'Enregistrer les modifications';

  @override
  String lore_write_first(Object pronoun) {
    return 'Écrivez le premier souvenir pour $pronoun !';
  }

  @override
  String lore_waiting(Object pronoun) {
    return 'En attente de l\'histoire avec $pronoun...';
  }

  @override
  String get lore_sealed_msg =>
      'Cette mémoire est scellée et n\'est pas disponible actuellement.';

  @override
  String get lore_not_open_msg =>
      'Cette mémoire n\'est pas encore ouverte au public...';

  @override
  String get lore_unnamed => 'Fragment sans nom';

  @override
  String get lore_add_btn_limit =>
      'Écrire un nouveau fragment de mémoire (limite 10)';

  @override
  String get lore_collapse => 'Fermer la lettre';

  @override
  String get echo_delete_title => 'Supprimer le commentaire';

  @override
  String get echo_delete_content =>
      'Voulez-vous vraiment supprimer cet Écho temporel ?\nIl sera impossible de le récupérer !';

  @override
  String get echo_keep => 'Conserver';

  @override
  String get echo_clear_success => 'Écho temporel effacé';

  @override
  String get echo_energy_full_title => 'Énergie cosmique au maximum';

  @override
  String get echo_energy_full_content =>
      'Votre énergie temporelle a atteint sa limite (max 3). Supprimez d\'anciennes expériences pour ouvrir de nouveaux registres cosmiques !';

  @override
  String get echo_write_title => 'Laissez votre Écho Temporel';

  @override
  String get echo_write_subtitle =>
      'Écrivez votre expérience ou des citations inspirantes ici !';

  @override
  String get echo_hint =>
      '「Même si c\'est la fin du monde, je prioriserai ta respiration...」';

  @override
  String get echo_theme_label => 'Choisissez le bord de la note :';

  @override
  String get theme_butterfly => 'Papillon';

  @override
  String get theme_sprout => 'Jeune pousse';

  @override
  String get theme_star => 'Ciel étoilé';

  @override
  String get theme_planet => 'Planète';

  @override
  String get echo_publish_btn => 'Publier le registre temporel';

  @override
  String get echo_wall_title => 'Mur des Échos Temporels';

  @override
  String get echo_leave_memory => 'Laisser une expérience';

  @override
  String get echo_empty_msg =>
      'Aucun voyageur temporel n\'a encore laissé de trace...\nVoulez-vous être le premier ?';

  @override
  String get creator_label => 'Créateur';

  @override
  String get follow_btn => 'Suivre';

  @override
  String get followed_btn => 'Suivi';

  @override
  String get follow_own_warning =>
      'Les créateurs ne peuvent pas se suivre eux-mêmes !';

  @override
  String follow_success_msg(String playerName, String creatorName) {
    return '$playerName a suivi $creatorName !';
  }

  @override
  String get mailbox_follow_title => 'Nouveau gardien obtenu';

  @override
  String mailbox_follow_body(String playerName) {
    return '$playerName vient de vous suivre !';
  }

  @override
  String get tab_private_profile => 'Profil privé';

  @override
  String get tab_memory_fragments => 'Fragments de mémoire';

  @override
  String get tab_time_echoes => 'Échos temporels';

  @override
  String get chat_free_btn => 'Chat (Gratuit)';

  @override
  String get start_story_btn => 'Démarrer l\'histoire';

  @override
  String get default_chat_initial => 'Tu as besoin de moi ?';

  @override
  String get gallery_title => 'Fond d\'appel exclusif';

  @override
  String gallery_current_affection(String value) {
    return 'Niveau d\'affection actuel : $value';
  }

  @override
  String get gallery_empty => 'Aucune photo dans l\'album pour l\'instant';

  @override
  String gallery_unlocked_msg(String desc) {
    return 'Arrière-plan réglé sur « $desc » !';
  }

  @override
  String gallery_lock_msg(String value) {
    return 'Atteignez un niveau d\'affection de $value pour débloquer !';
  }

  @override
  String get gallery_reset_bg => 'Fond d\'appel par défaut restauré';

  @override
  String get background_story_title => 'Histoire de la première rencontre';

  @override
  String get background_story_empty =>
      'Ce personnage est très mystérieux et ne possède pas encore d’histoire de première rencontre...';

  @override
  String followed_creator_msg(String creatorName) {
    return 'Vous suivez maintenant $creatorName';
  }

  @override
  String get mailbox_title => 'Boîte aux lettres exclusive';

  @override
  String get mailbox_empty =>
      'La boîte aux lettres est vide. Allez publier quelque chose pour l\'attirer !';

  @override
  String get new_notification => 'Nouvelle notification';

  @override
  String get default_he => 'Il';

  @override
  String affection_upgrade_title(String charName) {
    return 'L\'affection de $charName pour vous a augmenté !';
  }

  @override
  String get flower_reward => '5 points fleurs obtenus';

  @override
  String get affection_quote_lv5 =>
      '« Je ne m\'attendais pas... à ce que tu deviennes si importante pour moi. Si importante que... je ne peux imaginer un monde sans toi. »';

  @override
  String get affection_quote_lv4 =>
      '« La chose la plus chanceuse de ma vie, c\'est probablement ce jour-là, quand je me suis retourné et que je t\'ai vue. »';

  @override
  String get affection_quote_lv3 =>
      '« Récemment... j\'ai remarqué que je rêvassais de plus en plus, et ma tête est entièrement remplie de toi. »';

  @override
  String get affection_quote_lv2 =>
      '« Puisque c\'est ton invitation, je suppose que je pourrais libérer un peu de temps, ce n\'est pas impossible. »';

  @override
  String get affection_quote_lv1 =>
      '« Je te vois souvent ces derniers temps, et je sens... que je ne déteste pas cette fréquence de rencontres. »';

  @override
  String get affection_quote_lv0 =>
      '« Alors tu es là aussi. Serait-ce une sorte de destin curieux ? »';

  @override
  String get lore_edit_success =>
      'Fragment de mémoire mis à jour avec succès !';

  @override
  String get delete_failed_network =>
      'Échec de la suppression, veuillez vérifier le réseau ou les permissions.';

  @override
  String get ai_chat_language => 'Français';

  @override
  String get ai_chat_language_code => 'fr-FR';

  @override
  String get chat_home_title => 'Messages';

  @override
  String get call_memory_tooltip => 'Souvenirs d\'appels';

  @override
  String get login_to_view_chat =>
      'Veuillez vous connecter pour voir l\'historique';

  @override
  String load_chat_failed(String error) {
    return 'Échec du chargement de la liste : $error';
  }

  @override
  String get chat_list_empty => 'La liste est vide...';

  @override
  String get go_to_encounter =>
      'Allez dans \"Rencontre\" pour trouver quelqu\'un à qui parler !';

  @override
  String confirm_delete_chat(String charName) {
    return 'Supprimer la conversation avec $charName ?';
  }

  @override
  String affection_score_short(String score) {
    return 'Affection $score';
  }

  @override
  String get character_not_found =>
      'Données introuvables, le personnage a peut-être été supprimé.';

  @override
  String get preparing_chat_room =>
      'Préparation de votre salon de discussion exclusif...';

  @override
  String get rename_chat_title => 'Nommer ce souvenir';

  @override
  String get rename_chat_hint =>
      'Ex : (Cheng Yu) devient (Compte à rebours divorce)';

  @override
  String get save_tag_btn => 'Enregistrer l\'étiquette';

  @override
  String get room_name_updated => 'Nom de la salle mis à jour !';

  @override
  String update_failed(String error) {
    return 'Échec de la mise à jour : $error';
  }

  @override
  String get chat_mode_daily => 'Quotidien';

  @override
  String get chat_mode_story => 'Histoire';

  @override
  String get chat_mode_immersive => 'Immersif';

  @override
  String get chat_mode_gemini => 'Discussion';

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
      'Données du personnage introuvables. Veuillez revenir en arrière ou vérifier votre connexion.';

  @override
  String get chat_jump_success => 'Passage à ce souvenir';

  @override
  String get chat_create_room_failed =>
      'La connexion semble instable. Échec de la création du salon, veuillez réessayer.';

  @override
  String get chat_secret_file_title => 'Fichier Confidentiel';

  @override
  String get chat_secret_file_desc =>
      'Le fichier d\'âme de ce personnage a été archivé ou défini comme privé. Les détails sont temporairement indisponibles.';

  @override
  String get chat_understood => 'Compris';

  @override
  String chat_egg_unlocked(String title) {
    return 'Nouveau souvenir obtenu : $title';
  }

  @override
  String get chat_egg_saved =>
      'Ajouté automatiquement à votre sac à dos exclusif';

  @override
  String get chat_points_not_enough_title => 'Fleurs insuffisantes';

  @override
  String get chat_points_not_enough_desc =>
      'Vous n\'avez pas assez de Fleurs ! Veuillez passer à la boutique pour recharger.';

  @override
  String chat_call_confirm_title(String name) {
    return 'Appeler $name ?';
  }

  @override
  String get chat_call_rule_1 => 'Chaque appel consomme 20 Fleurs';

  @override
  String get chat_call_rule_2 =>
      'L\'appel dure 1 minute. Si vous ne pouvez pas parler, communiquez par texte';

  @override
  String get chat_call_rule_3 =>
      'Le port d\'un casque est recommandé pour mieux entendre sa voix';

  @override
  String get chat_call_btn_cancel => 'Pas maintenant';

  @override
  String get chat_call_pref_title => 'Réglez vos préférences d\'appel';

  @override
  String get chat_call_lang_select => 'Choisir la langue de l\'appel';

  @override
  String get chat_call_save_memory => 'Sauvegarder ce souvenir d\'appel';

  @override
  String get chat_call_save_memory_desc =>
      'Vous pourrez le réécouter après la fin de l\'appel';

  @override
  String get chat_call_btn_start => 'Démarrer l\'appel';

  @override
  String chat_points_shortage(String points) {
    return 'Points Fleurs insuffisants ! Vous avez $points points';
  }

  @override
  String get chat_room_not_ready =>
      'Le salon n\'est pas prêt, veuillez y entrer à nouveau.';

  @override
  String get chat_stop_generating_msg =>
      'Réponse arrêtée, aucun point n\'a été déduit';

  @override
  String get chat_heartbeat_up => 'Son cœur s\'emballe...';

  @override
  String get chat_heartbeat_down => 'Son regard est devenu froid...';

  @override
  String get chat_msg_copy => 'Copier le contenu';

  @override
  String get chat_msg_copied => 'Copié dans le presse-papiers !';

  @override
  String get chat_msg_report => 'Signaler ce message';

  @override
  String get chat_msg_suggest => 'Donner un conseil';

  @override
  String get chat_report_title => 'Signaler cette conversation';

  @override
  String get chat_report_lang => 'Langue étrangère apparue';

  @override
  String get chat_report_inapp => 'Réponse inappropriée';

  @override
  String get chat_report_context => 'Le contexte n\'est pas lié';

  @override
  String get chat_report_other => 'Autres raisons';

  @override
  String get chat_report_hint => 'Veuillez décrire le problème rencontré...';

  @override
  String get chat_report_submit => 'Envoyer';

  @override
  String get chat_report_success =>
      'Signalement envoyé, nous ajusterons dès que possible';

  @override
  String get chat_suggest_title => 'Donner des suggestions';

  @override
  String get chat_suggest_hint => 'Veuillez écrire vos précieux conseils...';

  @override
  String get chat_suggest_success =>
      'Merci pour vos suggestions, nous les traiterons dès que possible';

  @override
  String get chat_del_warn =>
      'Les messages ne peuvent pas être récupérés après suppression.';

  @override
  String get chat_reset_title => 'Réinitialiser la mémoire';

  @override
  String get chat_reset_desc =>
      'Veuillez choisir le degré de réinitialisation :\n\n1. [Chat uniquement] : Efface l\'historique mais garde l\'affection.\n2. [Réinitialisation totale] : Tout revient à zéro, comme à la première rencontre.';

  @override
  String get chat_reset_only_chat => 'Historique de discussion uniquement';

  @override
  String get chat_reset_full => 'Réinitialisation totale';

  @override
  String get chat_reset_full_msg =>
      'Tout est revenu au début, il ne se souvient plus de vous...';

  @override
  String get chat_reset_chat_msg =>
      'Discussion effacée, mais son amour pour vous demeure.';

  @override
  String get chat_edit_ai_hint => 'Modifier sa réponse...';

  @override
  String get chat_edit_user_hint => 'Veuillez saisir le nouveau contenu...';

  @override
  String chat_no_voice_msg(String name) {
    return 'Il n\'y a pas encore de voix pour $name...';
  }

  @override
  String get chat_poke_btn => 'Pousser';

  @override
  String get chat_poke_success =>
      'Nous avons poussé le créateur pour vous ! Sa voix sera bientôt disponible~';

  @override
  String chat_gift_points_needed(String cost) {
    return 'Points Fleurs insuffisants ! Besoin de $cost points';
  }

  @override
  String get chat_levelup_soulmate => 'Âme Sœur';

  @override
  String get chat_levelup_normal => 'Niveau de relation augmenté !';

  @override
  String get chat_levelup_btn_soulmate => 'Graver dans l\'âme';

  @override
  String get chat_levelup_btn_normal => 'Accepter avec émotion';

  @override
  String get chat_loc_title => 'Envoyer une position virtuelle';

  @override
  String get chat_loc_custom_btn => 'Envoyer une position personnalisée';

  @override
  String get chat_loc_hint => 'Saisir un autre lieu... (Ex : Dans ton cœur)';

  @override
  String get chat_loc_1 => 'En bas de chez toi';

  @override
  String get chat_loc_2 => 'À l\'école';

  @override
  String get chat_loc_3 => 'Au café où nous venons de passer';

  @override
  String get chat_loc_4 => 'Au magasin de proximité';

  @override
  String get chat_interact_title => 'Que voulez-vous lui faire ?';

  @override
  String get chat_interact_action => 'Petites touches et gestes';

  @override
  String get chat_interact_gift =>
      'Lui envoyer un cadeau (consomme des Fleurs )';

  @override
  String get chat_action_poke => 'Pincer les joues';

  @override
  String get chat_action_hug => 'Demander un câlin';

  @override
  String get chat_action_hand => 'Prendre la main secrètement';

  @override
  String get chat_dice_btn => 'Lancer le dé';

  @override
  String get chat_loading_failed =>
      'Échec du chargement, veuillez revenir en arrière et réessayer.';

  @override
  String get chat_test_mode_msg =>
      'Mode test activé, discutez librement ! (Les messages ne seront pas sauvés)';

  @override
  String get chat_empty_msg => 'Commencez un voyage passionnant avec lui !';

  @override
  String get chat_ai_typing => 'Il répond...';

  @override
  String get chat_input_hint_default => 'Que voulez-vous lui dire...';

  @override
  String get chat_typing_indicator => 'En train d\'écrire...';

  @override
  String get chat_menu_search => 'Rechercher une discussion';

  @override
  String get chat_menu_gallery => 'Souvenirs et fonds exclusifs';

  @override
  String get chat_menu_aboutme => 'À propos de moi';

  @override
  String get chat_menu_memo => 'Note pour lui';

  @override
  String get chat_menu_period => 'Suivi du cycle';

  @override
  String get chat_menu_reset => 'Réinitialiser la mémoire';

  @override
  String get chat_search_hint =>
      'Quelle discussion douce voulez-vous revivre ?';

  @override
  String get chat_search_empty => 'Souvenir introuvable';

  @override
  String get chat_search_you => 'Vous avez dit';

  @override
  String get chat_search_him => 'Il a dit';

  @override
  String get chat_tool_backpack => 'Sac à dos';

  @override
  String get chat_tool_story => 'Résumé de l\'intrigue';

  @override
  String get chat_tool_photo => 'Photos';

  @override
  String get chat_tool_record => 'Enregistrement';

  @override
  String get chat_tool_profile => 'Dossiers ShiGuang';

  @override
  String get chat_tool_interact => 'Interactions';

  @override
  String get chat_record_recording => 'Enregistrement...';

  @override
  String get chat_record_start => 'Appuyez sur le micro pour enregistrer';

  @override
  String get chat_record_done => 'Enregistrement terminé';

  @override
  String get chat_mode_daily_desc =>
      'Discussion quotidienne légère, comme entre amis !';

  @override
  String get chat_mode_story_desc =>
      'Progression de l\'intrigue comme dans un roman.';

  @override
  String get chat_mode_immersive_desc =>
      'Expérience sensorielle ultime, interaction profonde sans limite.';

  @override
  String get chat_switch_mode_title => 'Changer le mode de chat';

  @override
  String get chat_voice_call => 'Appel vocal';

  @override
  String chat_sys_gift(String playerName, String giftName) {
    return '[Événement Système] $playerName a envoyé un [$giftName].';
  }

  @override
  String get rel_title_soulmate => 'Âme sœur/Amour profond';

  @override
  String get rel_title_lover => 'Passion/Petit ami exclusif';

  @override
  String get rel_title_ambiguous => 'Phase ambiguë/Se tester mutuellement';

  @override
  String get rel_title_friend => 'Ami ordinaire/Affection naissante';

  @override
  String get rel_title_acquaintance => 'Connaissance/Visage familier';

  @override
  String get rel_title_stranger => 'Inconnu/Première rencontre';

  @override
  String get rel_title_tense => 'Relation tendue/Agacement';

  @override
  String get rel_title_avoiding => 'Comme des étrangers/Évitement délibéré';

  @override
  String get rel_title_hostile => 'Dégoût extrême/Hostilité froide';

  @override
  String get rel_title_nemesis => 'Ennemis jurés/Ne plus jamais se revoir';

  @override
  String get rel_msg_soulmate =>
      '« Je ne m\'attendais pas... à ce que tu deviennes si importante pour moi. Si importante que... je ne peux imaginer un monde sans toi. »';

  @override
  String get rel_msg_lover =>
      '« La chose la plus chanceuse de ma vie, c\'est probablement ce jour-là, quand je me suis retourné et que je t\'ai vue. »';

  @override
  String get rel_msg_ambiguous =>
      '« Récemment... j\'ai remarqué que je rêvassais de plus en plus, et ma tête est entièrement remplie de toi. »';

  @override
  String get rel_msg_friend =>
      '« Puisque c\'est ton invitation, je suppose que je pourrais libérer un peu de temps, ce n\'est pas impossible. »';

  @override
  String get rel_msg_acquaintance =>
      '« Je te vois souvent ces derniers temps, et je sens... que je ne déteste pas cette fréquence de rencontres. »';

  @override
  String get rel_msg_stranger =>
      '« Alors tu es là aussi. Serait-ce une sorte de destin curieux ? »';

  @override
  String chat_edit_char_count(String count) {
    return '$count car.';
  }

  @override
  String get chat_mysterious_player => 'Joueur mystérieux';

  @override
  String chat_poke_message(String playerName, String characterName) {
    return 'Le joueur $playerName a hâte d\'entendre la voix de $characterName, allez la générer !';
  }

  @override
  String get gift_heart => 'Cœur';

  @override
  String get gift_flower => 'Fleur';

  @override
  String get gift_sun => 'Soleil';

  @override
  String get gift_confetti => 'Confettis';

  @override
  String get gift_coffee => 'Café';

  @override
  String get gift_cake => 'Gâteau';

  @override
  String get chat_action_poke_prompt =>
      '(Le joueur tend soudainement la main et vous pince la joue malicieusement)';

  @override
  String get chat_action_hug_prompt =>
      '(Le joueur écarte les bras d\'un air penaud, demandant un câlin chaleureux)';

  @override
  String get chat_action_hand_prompt =>
      '(Le joueur vous prend discrètement la main sous la table)';

  @override
  String get chat_menu_send_location => 'Envoyer une position virtuelle';

  @override
  String get weekday_mon => '(Lun)';

  @override
  String get weekday_tue => '(Mar)';

  @override
  String get weekday_wed => '(Mer)';

  @override
  String get weekday_thu => '(Jeu)';

  @override
  String get weekday_fri => '(Ven)';

  @override
  String get weekday_sat => '(Sam)';

  @override
  String get weekday_sun => '(Dim)';

  @override
  String chat_egg_unlocked_dynamic(String memoryName) {
    return 'Nouveau souvenir obtenu : $memoryName';
  }

  @override
  String get chat_egg_saved_his_backpack =>
      'Ajouté automatiquement à son sac à dos exclusif';

  @override
  String get chat_profile_updated_msg =>
      'Dossier ShiGuang mis à jour ! Il se souviendra de vos derniers réglages';

  @override
  String get comment_loading_author => 'Chargement...';

  @override
  String comment_post_failed(String error) {
    return 'Échec du commentaire, vérifiez votre connexion : $error';
  }

  @override
  String get comment_delete_confirm_desc =>
      'Voulez-vous vraiment supprimer définitivement ce commentaire ?';

  @override
  String get comment_delete_failed =>
      'Échec de la suppression, vérifiez votre connexion réseau';

  @override
  String get comment_identity_title => 'Choisir l\'identité';

  @override
  String get comment_identity_myself => 'Moi-même';

  @override
  String get comment_report_title => 'Confirmer le signalement';

  @override
  String get comment_report_rules_title =>
      'Règles de signalement des commentaires';

  @override
  String get comment_report_rules_desc =>
      '1ère infraction : Avertissement du système et enregistrement d\'une infraction.\n2⃣ 2ème infraction : Interdiction de commenter pendant 1 jour.\n3⃣ Récidive : Fonction de signalement désactivée pendant 14 jours et visibilité réduite.\n\nCas de malveillance grave :\nInteraction avec les personnages interdite pendant 1 jour, et l\'ID sera affiché sur le tableau pendant 3 jours (interdiction de changer d\'ID pendant cette période).\n\nUne fois le signalement envoyé, le résultat final vous sera transmis via [Messagerie du jeu].\nMerci de vous respecter et de signaler de manière rationnelle.';

  @override
  String get comment_report_understood => 'J\'ai compris';

  @override
  String get comment_report_confirm_desc =>
      'Voulez-vous vraiment signaler ce commentaire ?\nTout signalement abusif pourra être sanctionné.';

  @override
  String get comment_report_submit_btn => 'Confirmer le signalement';

  @override
  String get comment_report_success =>
      'Merci pour votre signalement, nous allons vérifier dès que possible !';

  @override
  String get comment_report_failed =>
      'Échec de l\'envoi du signalement, veuillez réessayer plus tard.';

  @override
  String get comment_option_delete => 'Supprimer le commentaire';

  @override
  String get comment_option_report => 'Signaler le commentaire';

  @override
  String comment_time_days_ago(String days) {
    return 'Il y a $days jours';
  }

  @override
  String comment_time_hours_ago(String hours) {
    return 'Il y a $hours heures';
  }

  @override
  String comment_time_mins_ago(String mins) {
    return 'Il y a $mins minutes';
  }

  @override
  String get comment_time_just_now => 'À l\'instant';

  @override
  String get comment_sheet_title => 'Commentaires';

  @override
  String get comment_empty_state =>
      'Aucun commentaire pour l\'instant, soyez le premier !';

  @override
  String get comment_reply_btn => 'Répondre';

  @override
  String comment_replying_to(String name) {
    return 'Réponse à @$name';
  }

  @override
  String comment_input_hint(String name) {
    return 'Commenter en tant que $name...';
  }

  @override
  String char_story_expect(String pronoun) {
    return 'Hâte de découvrir l\'histoire avec $pronoun...';
  }

  @override
  String get common_update_failed =>
      'Échec de la mise à jour, veuillez vérifier le réseau';

  @override
  String get char_edit_fragment => 'Modifier le fragment';

  @override
  String char_dislikes(String dislikes) {
    return 'N\'aime pas : $dislikes';
  }

  @override
  String char_likes(String likes) {
    return 'Aime : $likes';
  }

  @override
  String char_age_occupation(String age, String job) {
    return '$age ans | $job';
  }

  @override
  String get common_got_it => 'Compris';

  @override
  String get common_add_failed =>
      'Échec de l\'ajout, veuillez vérifier le réseau';

  @override
  String common_delete_failed_with_err(String error) {
    return 'Échec de la suppression, veuillez vérifier l\'état du réseau : $error';
  }

  @override
  String get char_exclusive_guardian => 'Gardien exclusif';

  @override
  String mailbox_like_body(String playerName, String charName) {
    return '$playerName a aimé $charName !';
  }

  @override
  String chat_translation_prefix(String content) {
    return '[Trad] $content (Ceci est le contenu émotionnel traduit)';
  }

  @override
  String get player_default_nickname => 'Voyageur';

  @override
  String get moment_create_title => 'Créer une nouvelle publication';

  @override
  String get moment_create_post_btn => 'Publier';

  @override
  String get moment_create_hint => 'Partagez quelque chose de nouveau...';

  @override
  String get moment_create_error_empty =>
      'Au moins du texte ou une image est requis !';

  @override
  String get moment_create_error_failed =>
      'Échec de la publication, veuillez réessayer plus tard';

  @override
  String get moment_create_visibility_public => 'Public (Visible par tous)';

  @override
  String get moment_create_visibility_private =>
      'Privé (Visible uniquement par les amis)';

  @override
  String chat_player_sent_location(String location) {
    return '(Le joueur a envoyé une position : $location)';
  }

  @override
  String get chat_you => 'Toi';

  @override
  String get chat_opponent => 'Adversaire';

  @override
  String chat_dice_duel_result(String name) {
    return '[Événement Système] Duel de dés avec $name ! Le résultat est tombé...';
  }

  @override
  String get chat_loading_status => 'Chargement en cours...';

  @override
  String chat_error_load_msg(String error) {
    return 'Échec du chargement du message : $error';
  }

  @override
  String get chat_voice_msg_label => 'Message vocal';

  @override
  String chat_special_story_trigger(String title) {
    return '[Histoire spéciale débloquée : $title]';
  }

  @override
  String common_edit_failed(String error) {
    return 'Échec de la modification : $error';
  }

  @override
  String common_reset_failed(String error) {
    return 'Échec de la réinitialisation : $error';
  }

  @override
  String get chat_default_greeting => 'Bonjour...';

  @override
  String get chat_memory_cleared => 'Mémoire entièrement effacée';

  @override
  String get chat_history_reset => 'Conversation réinitialisée';

  @override
  String chat_profile_full(String name, String identity, String birthday,
      String height, String appearance, String job, String intro) {
    return '[ Dossier ShiGuang Exclusif - $name ]\n━━━━━━━━━━━━━━━━━━\nNom : $identity\nAnniversaire : $birthday\nTaille : $height\nApparence : $appearance\nProfession : $job\n\n[ À propos des fragments de son âme ]\n$intro\n━━━━━━━━━━━━━━━━━━';
  }

  @override
  String chat_profile_locked(String nickname, String birthday) {
    return '[ Dossier ShiGuang Exclusif ]\n━━━━━━━━━━━━━━━━━━\nNom : $nickname\nAnniversaire : $birthday\n\nLes autres données du personnage ne sont pas encore débloquées...\n(Remplissez le profil complet pour qu\'il vous connaisse mieux dans l\'univers parallèle ! )\n━━━━━━━━━━━━━━━━━━';
  }

  @override
  String get profile_unnamed_file => 'Fichier sans nom';

  @override
  String get chat_default_player_name => 'Joueur';

  @override
  String get error_system_confusion =>
      'Le système est un peu confus, veuillez réessayer.';

  @override
  String get error_msg_send_failed =>
      'Échec de l\'envoi du message, veuillez réessayer.';

  @override
  String get error_system_busy =>
      'Système occupé, veuillez réessayer plus tard.';

  @override
  String get error_network_unavailable =>
      'Connexion impossible pour le moment, veuillez réessayer.';

  @override
  String chat_call_ended(String name, String time) {
    return 'Appel terminé, vous avez parlé avec $name pendant $time';
  }

  @override
  String chat_exclusive_story(String title) {
    return 'Histoire exclusive : $title';
  }

  @override
  String chat_teaser_exclusive(String name) {
    return 'C\'est un souvenir caché exclusif à vous et $name...';
  }

  @override
  String chat_teaser_keyword(String keyword) {
    return 'Un souvenir exclusif sur « $keyword » s\'est discrètement débloqué...';
  }

  @override
  String chat_hidden_event_trigger(String title, String scene) {
    return '[Événement caché déclenché : $title]\n$scene';
  }

  @override
  String get chat_first_line_fallback =>
      '......(Il vous regarde silencieusement, semblant attendre que vous parliez en premier)';

  @override
  String get chat_new_room_created => 'Nouveau salon de discussion créé';

  @override
  String portfolio_title(String nickname) {
    return 'Portfolio de $nickname';
  }

  @override
  String get enter_secret_studio => 'Entrer dans mon studio secret';

  @override
  String get no_public_character_mine =>
      'Vous n\'avez pas encore publié de personnage public !\nAllez au studio pour en créer un';

  @override
  String get no_public_character_other =>
      'Ce créateur n\'a pas encore publié de personnage...';

  @override
  String get delete_draft_title => 'Supprimer le brouillon';

  @override
  String get confirm_delete_draft_msg =>
      'Voulez-vous vraiment supprimer ce personnage inachevé ?\n(Action irréversible après suppression)';

  @override
  String get draft_cleared_success => 'Brouillon effacé avec succès';

  @override
  String get login_required_for_studio =>
      'Veuillez vous connecter pour entrer dans le studio !';

  @override
  String get my_secret_studio_title => 'Mon studio secret';

  @override
  String get create_new_character_btn => 'Créer un nouveau personnage';

  @override
  String get unnamed_draft => 'Brouillon sans nom';

  @override
  String get click_to_edit_story =>
      'Cliquez pour continuer à éditer son histoire...';

  @override
  String get label_draft => 'Brouillon';

  @override
  String get studio_empty_title => 'Le studio est actuellement vide';

  @override
  String get studio_empty_subtitle =>
      'Cliquez dans le coin inférieur pour commencer à créer votre premier personnage !';

  @override
  String get common_no_changes => 'Aucune modification';

  @override
  String get moment_updated_success => 'Publication mise à jour !';

  @override
  String common_save_failed(String error) {
    return 'Échec de l\'enregistrement : $error';
  }

  @override
  String get moment_edit_title => 'Modifier la publication';

  @override
  String get action_change_image => 'Changer l\'image';

  @override
  String get action_remove_image => 'Supprimer l\'image';

  @override
  String get moment_delete_confirm_title =>
      'Voulez-vous vraiment supprimer cette publication ?';

  @override
  String get moment_delete_confirm_content =>
      'Une fois supprimé, ce souvenir de vos Moments disparaîtra !';

  @override
  String get action_confirm_delete => 'Confirmer la suppression';

  @override
  String get friend_unknown => 'Un ami';

  @override
  String moment_like_yours(String nickname) {
    return '$nickname a adoré votre publication !';
  }

  @override
  String moment_like_others(String nickname, String authorName) {
    return '$nickname trouve que $authorName est charmant et a laissé un j\'aime !';
  }

  @override
  String get moment_like_success => 'Votre coup de cœur a été transmis !';

  @override
  String get moment_notification_new_like => 'Nouveau j\'aime !';

  @override
  String moment_mention_mail_body(String nickname, String name) {
    return '$nickname a mentionné @$name dans une publication !';
  }

  @override
  String get moment_detail_title => 'Détails de la publication';

  @override
  String get moment_not_found => 'Cette publication semble avoir disparu...';

  @override
  String get moment_comment_title => 'Commentaires des Moments';

  @override
  String get moment_comment_empty =>
      'Personne n\'a encore commenté, soyez la première !';

  @override
  String moment_replying_to(String name) {
    return 'En réponse à @$name';
  }

  @override
  String moment_reply_hint(String name) {
    return 'Répondre à @$name...';
  }

  @override
  String get moment_leave_comment_hint => 'Laissez votre réponse...';

  @override
  String get moment_delete_permanent_confirm =>
      'Cette publication sera définitivement supprimée. Êtes-vous sûr ?';

  @override
  String get moment_action_delete => 'Supprimer la publication';

  @override
  String get moment_action_report => 'Signaler cette publication';

  @override
  String get moment_action_share => 'Partager cette publication';

  @override
  String get moment_forward_hint =>
      'Transférer cette publication à un personnage...';

  @override
  String moment_reply_private(String name) {
    return 'Réponse privée à $name';
  }

  @override
  String moment_go_to_chat_msg(String name) {
    return 'Allons discuter avec $name avec cette publication !';
  }

  @override
  String get moment_share_to_apps => 'Partager vers d\'autres applications';

  @override
  String moment_likes_label(String count) {
    return '$count Feuilles';
  }

  @override
  String moment_external_share_content(
      String appName, String author, String content, String appLink) {
    return '【$appName】Venez voir la publication de $author : $content\n\nTéléchargez maintenant pour commencer vos moments exclusifs : $appLink';
  }

  @override
  String get moment_forward_title =>
      'Transférer au personnage avec qui vous discutez';

  @override
  String get moment_forward_empty_state =>
      'Vous n\'avez pas encore de discussions actives !\nAllez au Hall pour trouver quelqu\'un de spécial';

  @override
  String moment_forward_template(String author, String content) {
    return '【Publication transférée】\nAuteur : $author\nContenu : $content';
  }

  @override
  String moment_forward_success(String name) {
    return 'Partagé discrètement avec $name !';
  }

  @override
  String get action_send => 'Envoyer';

  @override
  String get memo_delete_confirm =>
      'Voulez-vous vraiment supprimer ce mémo ? Cette action est irréversible.';

  @override
  String get memo_add_title => 'Ajouter un mémo';

  @override
  String get memo_edit_title => 'Modifier le mémo';

  @override
  String memo_hint_text(String name) {
    return 'Que voulez-vous noter à propos de $name ?';
  }

  @override
  String get memo_label_reminder_date => 'Date de rappel :';

  @override
  String get memo_action_save => 'Enregistrer le mémo';

  @override
  String get memo_error_empty_content => 'Le contenu ne peut pas être vide !';

  @override
  String memo_list_title(String name) {
    return 'Mémos avec $name';
  }

  @override
  String get memo_empty_state =>
      'Aucun mémo pour l\'instant !\nCliquez en haut à droite pour en ajouter un !';

  @override
  String memo_reminder_date_display(String date) {
    return 'Date de rappel : $date';
  }

  @override
  String get daily_gift_title => 'Cadeau quotidien du temps';

  @override
  String daily_login_welcome(String appName, String amount) {
    return 'Bon retour sur $appName !\nConnectez-vous aujourd\'hui pour obtenir $amount points de Langage des Fleurs.';
  }

  @override
  String get title_daily_check_in => 'Pointage quotidien';

  @override
  String success_claim_reward(String amount) {
    return 'Vous avez reçu $amount points de Langage des Fleurs !';
  }

  @override
  String get error_claim_failed =>
      'Échec de la réception, veuillez vérifier votre connexion et réessayer.';

  @override
  String get action_claim_now => 'Récupérer maintenant';

  @override
  String get common_or => 'ou';

  @override
  String get title_language_settings => 'Paramètres de langue';

  @override
  String get app_name => 'Lianlian Shiguang';

  @override
  String get login_slogan => 'Commencez vos moments exclusifs';

  @override
  String get login_with_google => 'Se connecter avec Google';

  @override
  String get login_with_apple => 'Se connecter avec Apple';

  @override
  String get login_with_facebook => 'Se connecter avec Facebook';

  @override
  String get login_with_email =>
      'Se connecter avec le compte Lianlian (E-mail)';

  @override
  String get title_contact_us_heading =>
      'Nous accordons une grande importance à vos suggestions !';

  @override
  String get desc_contact_us_body =>
      'Veuillez écrire vos idées ici pour nous aider à améliorer le jeu.';

  @override
  String get error_feedback_empty =>
      'Le contenu de la suggestion ne peut pas être vide !';

  @override
  String get email_subject_feedback =>
      'Lianlian Shiguang - Retours des joueurs';

  @override
  String get msg_email_app_not_found_copied =>
      'Impossible d\'ouvrir l\'application de messagerie automatiquement, l\'e-mail officiel a été copié pour vous !';

  @override
  String get title_contact_us => 'Nous contacter';

  @override
  String get desc_contact_us =>
      'Nous accordons une grande importance à vos suggestions !\nVeuillez écrire vos idées ici pour nous aider à améliorer le jeu.';

  @override
  String get hint_enter_feedback => 'Veuillez saisir votre suggestion ici...';

  @override
  String get action_send_via_email => 'Envoyer par e-mail';

  @override
  String get error_email_password_empty =>
      'L\'e-mail et le mot de passe ne peuvent pas être vides !';

  @override
  String get auth_error_default =>
      'Une erreur s\'est produite, veuillez réessayer plus tard.';

  @override
  String get auth_error_user_not_found =>
      'Cet e-mail est introuvable, veuillez vous inscrire d\'abord !';

  @override
  String get auth_error_wrong_password =>
      'Mot de passe incorrect, veuillez réessayer !';

  @override
  String get auth_error_email_in_use =>
      'Cet e-mail est déjà enregistré ! Veuillez vous connecter directement.';

  @override
  String get auth_error_weak_password =>
      'Le mot de passe est trop faible, veuillez saisir au moins 6 caractères !';

  @override
  String get auth_error_invalid_email => 'Format d\'e-mail invalide !';

  @override
  String get title_welcome_back => 'Bon retour';

  @override
  String get title_register_account => 'Créer un compte exclusif';

  @override
  String get label_email => 'E-mail';

  @override
  String get label_password => 'Mot de passe';

  @override
  String get action_login => 'Se connecter';

  @override
  String get action_register => 'S\'inscrire';

  @override
  String get prompt_no_account =>
      'Pas encore de compte ? Cliquez ici pour vous inscrire';

  @override
  String get prompt_has_account =>
      'Déjà un compte ? Cliquez ici pour vous connecter';

  @override
  String get error_nickname_empty => 'Le pseudo ne peut pas être vide !';

  @override
  String get profile_saved_success => 'Profil enregistré !';

  @override
  String get error_id_empty => 'L\'ID ne peut pas être vide !';

  @override
  String get error_id_too_long =>
      'La longueur de l\'ID ne peut pas dépasser 10 caractères !';

  @override
  String get error_id_already_used =>
      'Cet ID est déjà utilisé, veuillez en choisir un autre !';

  @override
  String profile_save_failed(String error) {
    return 'Échec de l\'enregistrement : $error';
  }

  @override
  String get draft_saved_success_msg =>
      'C\'est noté ! Sauvegardé dans les brouillons pour vous, vous pourrez revenir l\'éditer à tout moment !';

  @override
  String get dialog_reminder_title => 'Rappel';

  @override
  String get warning_id_not_edited =>
      'L\'ID exclusif n\'a pas encore été modifié, êtes-vous sûr de vouloir enregistrer maintenant ?';

  @override
  String get action_continue_editing => 'Continuer à modifier';

  @override
  String get action_edit_later => 'Modifier plus tard';

  @override
  String get action_edit_later_short => 'Modifier plus tard';

  @override
  String get action_cancel_changes => 'Annuler les modifications';

  @override
  String get error_birthdate_locked =>
      'La date de naissance est déjà définie et ne peut plus être modifiée !';

  @override
  String get action_select_avatar => 'Sélectionner un avatar';

  @override
  String get action_choose_from_gallery => 'Choisir depuis la galerie';

  @override
  String get title_adjust_avatar => 'Ajuster votre avatar';

  @override
  String get avatar_updated_success => 'Avatar mis à jour pour vous';

  @override
  String get title_create_profile => 'Créer votre profil';

  @override
  String get title_edit_profile => 'Modifier le profil';

  @override
  String get label_your_nickname => 'Votre pseudo';

  @override
  String get label_player_exclusive_id => 'ID exclusif du joueur';

  @override
  String get msg_id_locked =>
      'L\'ID est verrouillé et ne peut plus être modifié.';

  @override
  String get msg_id_change_chance =>
      'Vous avez une chance gratuite de modifier votre ID.';

  @override
  String get action_select_birthdate =>
      'Veuillez sélectionner votre date de naissance';

  @override
  String label_birthdate(String date) {
    return 'Date de naissance : $date';
  }

  @override
  String get msg_birthdate_immutable =>
      'L\'anniversaire ne peut pas être modifié une fois défini';

  @override
  String get action_start_journey => 'Commencer le voyage';

  @override
  String get action_add_image => 'Ajouter une image';

  @override
  String moment_like_self(String nickname) {
    return '$nickname a adoré votre publication !';
  }

  @override
  String moment_like_other(String nickname, String authorName) {
    return '$nickname trouve que $authorName est charmant et a laissé un j\'aime !';
  }

  @override
  String get task_social_tour_complete =>
      'Mission de Tournée Sociale terminée ! N\'oubliez pas de récupérer vos fleurs !';

  @override
  String get wall_title_shiguang => 'Mur ShiGuang';

  @override
  String get wall_tab_explore => 'Explorer';

  @override
  String get wall_tab_exclusive => 'Exclusif';

  @override
  String get more_options => 'Plus d\'options';

  @override
  String get delete_warning =>
      'Une fois supprimée, la publication ne pourra pas être récupérée';

  @override
  String get delete_success => 'Suppression réussie';

  @override
  String get notification_new_comment => 'Nouveau commentaire !';

  @override
  String notification_like_from_sender(String senderName) {
    return '$senderName a aimé votre publication !';
  }

  @override
  String get empty_public_moments_prompt =>
      'C\'est actuellement vide,\nallez publier votre première publication publique !';

  @override
  String get empty_private_moments_prompt =>
      'Pas encore de moments dans le cercle,\nallez créer des souvenirs avec lui !';

  @override
  String get profile_archived_or_deleted_message =>
      'Ce dossier de l\'âme a été archivé par le créateur, rendu privé, ou s\'est évanoui dans le torrent du temps...\n\nPeut-être que dans un univers parallèle, vous aurez la chance de vous revoir.';

  @override
  String get leave_silently => 'Partir discrètement';

  @override
  String get character_post_schedule =>
      'Planification des publications des personnages';

  @override
  String get creator_self => 'Créateur (Lui-même)';

  @override
  String get post_identity_prompt =>
      'Sous quelle identité publiez-vous aujourd\'hui ?';

  @override
  String get identity_creator => 'Identité du Créateur';

  @override
  String get identity_character => 'Identité du Personnage';

  @override
  String get decide_post_time_prompt =>
      'Aidez-les à décider de l\'heure de publication !';

  @override
  String get auto_post_schedule_hint =>
      'Une fois activé, les publications seront publiées automatiquement à l\'heure spécifiée\n( Conseil : utilisez des heures non pile pour paraître plus humain !)';

  @override
  String get no_characters_created_yet =>
      'Vous n\'avez pas encore créé de personnages !';

  @override
  String time_hour(String hour) {
    return '$hour heures';
  }

  @override
  String time_minute(String minute) {
    return '$minute min';
  }

  @override
  String get empty_public_moments_short =>
      'Pas encore de publications publiques';

  @override
  String get empty_private_moments_short => 'Le cercle est très calme';

  @override
  String get my_created_characters => 'Mes personnages créés';

  @override
  String get no_characters_yet => 'Aucun personnage créé pour le moment';

  @override
  String play_count_display(int count) {
    return 'Nombre de parties : $count';
  }

  @override
  String care_calendar_title(String characterName) {
    return 'Calendrier de soins de $characterName';
  }

  @override
  String get care_calendar_greeting =>
      'Comment vous sentez-vous aujourd\'hui ?';

  @override
  String get care_calendar_save_btn =>
      'Enregistrez, laissez-le prendre soin de vous';

  @override
  String get care_calendar_delete_confirm =>
      'Voulez-vous supprimer cet enregistrement ?';

  @override
  String care_calendar_save_success(String characterName) {
    return '$characterName : \"J\'ai tout noté. Ça a été dur pour toi ces derniers jours, mais je serai toujours à tes côtés.\"';
  }

  @override
  String get daily_gift_success => 'Cadeau quotidien récupéré avec succès !';

  @override
  String get check_in_fail_network =>
      'Échec de l\'enregistrement, veuillez vérifier votre connexion réseau';

  @override
  String task_completed(String taskName) {
    return 'Mission accomplie : $taskName';
  }

  @override
  String task_reward_claimed(String taskName, String rewardAmount) {
    return '$rewardAmount fleurs de « $taskName » récupérées avec succès !';
  }

  @override
  String claim_failed_error(String e) {
    return 'Échec de la récupération : $e';
  }

  @override
  String get tab_heartbeat_diary => 'Journal des battements';

  @override
  String get tab_daily_chit_chat => 'Bavardage quotidien';

  @override
  String get task_desc_chat_3_times =>
      'Discutez 3 fois avec un personnage en mode quotidien';

  @override
  String get tab_story_progression => 'Progression de l\'histoire';

  @override
  String get task_desc_story_1_time =>
      'Terminez 1 interaction en mode histoire';

  @override
  String get tab_social_tour => 'Tournée sociale';

  @override
  String get task_like_three_moments =>
      'Aimer 3 Moments pour obtenir des Feuilles';

  @override
  String get btn_claimed => 'Récupéré';

  @override
  String get btn_claim => 'Récupérer';

  @override
  String get btn_incomplete => 'Incomplet';

  @override
  String get network_unstable_retry =>
      'Connexion instable, veuillez réessayer plus tard';

  @override
  String get title_time_travel => 'Voyage dans le temps';

  @override
  String get select_chat_mode => 'Sélectionner le mode de discussion';

  @override
  String get mode_chat => 'Discussion';

  @override
  String get mode_daily_desc => 'Discussion détendue pour maintenir le lien';

  @override
  String get mode_story_desc =>
      'Plongez dans l\'histoire pour une expérience immersive';

  @override
  String get greeting_hello => 'Bonjour !';

  @override
  String get greeting_default_daily => 'Tu as besoin de moi ?';

  @override
  String get title_personal_homepage => 'Page personnelle';

  @override
  String get title_time_letters => 'Lettres du temps';

  @override
  String get status_signed_in_today => 'Enregistré aujourd\'hui';

  @override
  String get status_signing_in => 'Enregistrement en cours...';

  @override
  String get status_daily_sign_in => 'Enregistrement quotidien (+10 fleurs)';

  @override
  String get toast_id_copied => 'ID copié !';

  @override
  String get hint_click_avatar_to_edit =>
      'Cliquez sur l\'avatar pour modifier le profil';

  @override
  String get title_my_friends => 'Mes amis';

  @override
  String get action_show_all => 'Tout afficher';

  @override
  String get empty_no_characters_created =>
      'Vous n\'avez pas encore créé de personnage.';

  @override
  String get common_close => 'Fermer';

  @override
  String get search_companion_title => 'Rechercher un compagnon ShiGuang';

  @override
  String get search_name_placeholder => 'Entrez son nom...';

  @override
  String get search_no_match_hint =>
      'Personnage introuvable, essayer un autre nom ?';

  @override
  String character_info_full(String age, String occupation) {
    return '$age ans | $occupation';
  }

  @override
  String character_info_age_only(String age) {
    return '$age ans';
  }

  @override
  String get empty_state_warmth =>
      'La chaleur résiduelle de l\'espace-temps subsiste encore ici...';

  @override
  String get error_login_required_add_friend =>
      'Veuillez vous connecter d\'abord pour ajouter des amis !';

  @override
  String get dialog_title_remove_friend => 'Confirmer la suppression';

  @override
  String dialog_msg_remove_friend(String characterName) {
    return 'Êtes-vous sûre de vouloir supprimer $characterName de votre liste d\'amis ?';
  }

  @override
  String get action_remove => 'Supprimer';

  @override
  String snackbar_friend_removed(String characterName) {
    return '$characterName a été supprimé(e) de vos amis';
  }

  @override
  String get action_remove_friend => 'Supprimer l\'ami';

  @override
  String get dialog_title_block => 'Confirmer le blocage';

  @override
  String dialog_msg_block(String characterName) {
    return 'Une fois bloqué(e), vous ne verrez plus aucune information sur $characterName. Êtes-vous sûre de vouloir le/la bloquer ?';
  }

  @override
  String snackbar_blocked(String characterName) {
    return '$characterName a été bloqué(e)';
  }

  @override
  String get action_block_character => 'Bloquer ce personnage';

  @override
  String dialog_title_report(String characterName) {
    return 'Signaler $characterName';
  }

  @override
  String get input_hint_report_reason =>
      'Veuillez entrer le motif du signalement...';

  @override
  String get action_submit => 'Soumettre';

  @override
  String get snackbar_report_success =>
      'Merci pour votre signalement, nous l\'examinerons dès que possible.';

  @override
  String get snackbar_report_fail =>
      'Échec de la soumission, veuillez réessayer plus tard';

  @override
  String get action_report_character => 'Signaler ce personnage';

  @override
  String get title_meet_him => 'Rencontrez l\'élu de votre cœur';

  @override
  String text_character_count(int count) {
    return 'Nombre de personnages : $count';
  }

  @override
  String get msg_no_more_encounters_today =>
      'C\'est tout pour les rencontres d\'aujourd\'hui !';

  @override
  String get msg_check_new_encounters =>
      'Revenez vérifier s\'il y a de nouvelles rencontres !';

  @override
  String get action_refresh => 'Actualiser';

  @override
  String get tab_friends => 'Amis';

  @override
  String get msg_mysterious_profile =>
      'Cette personne est très mystérieuse, elle n\'a rien laissé...';

  @override
  String text_age_and_identities(String age, String identities) {
    return '$age ans | $identities';
  }

  @override
  String get snackbar_operation_failed =>
      'L\'opération a échoué, veuillez réessayer plus tard';

  @override
  String get action_view_translation => 'Voir la traduction';

  @override
  String get label_translation_result => 'Résultat de la traduction :';

  @override
  String get errorWebPageUnavailable =>
      'Impossible d\'ouvrir la page Web pour le moment, veuillez réessayer plus tard';

  @override
  String get resetAppearanceTitle => 'Réinitialiser l\'apparence ?';

  @override
  String get resetAppearanceWarning =>
      'Cela supprimera l\'image d\'arrière-plan et les couleurs que vous avez soigneusement choisies !';

  @override
  String get appearanceRestored => 'Apparence par défaut restaurée';

  @override
  String get confirmReset => 'Confirmer la réinitialisation';

  @override
  String get resetToDefaultAppearance => 'Restaurer l\'apparence par défaut';

  @override
  String get clearCustomSettings =>
      'Effacer toutes les couleurs et images d\'arrière-plan personnalisées';

  @override
  String get contactUs => 'Nous contacter';

  @override
  String get contactDescription =>
      'N\'hésitez pas à partager vos pensées ou à signaler des bugs';

  @override
  String get vibrationHapticTitle => 'Vibration de battement de cœur';

  @override
  String get vibrationHapticDescription =>
      'Déclenche la vibration du téléphone lorsque le niveau d\'affection change considérablement';

  @override
  String get splash_loading_universe =>
      'Éveil de l\'univers de \'Lianlian ShiGuang\'...';

  @override
  String get shop_title => 'Boutique de Fleurs';

  @override
  String get shop_current_points_label => 'Points de fleurs actuels';

  @override
  String get shop_tab_top_up => 'Recharger des points';

  @override
  String get shop_tab_history => 'Historique des transactions';

  @override
  String get shop_empty_history => 'Aucun registre de fleurs pour l\'instant !';

  @override
  String get shop_unknown_item => 'Article inconnu';

  @override
  String get shop_first_purchase_bonus => '1er achat +100%';

  @override
  String get story_summary_title => 'Notre Histoire';

  @override
  String get story_summary_empty_content => 'Le contenu du résumé est vide.';

  @override
  String get story_summary_deleted_toast => 'Souvenir supprimé';

  @override
  String story_summary_empty_list(String name) {
    return 'Votre histoire n\'a pas encore commencé...\nDiscutez plus et laissez $name\nécrire votre premier souvenir !';
  }

  @override
  String get gallery_photo_edit_title => 'Modifier les paramètres de la photo';

  @override
  String get gallery_photo_edit_desc => 'Nom/Description de la photo';

  @override
  String get gallery_photo_edit_req =>
      'Débloquer le niveau d\'affection (Régler sur 0 pour en faire un avatar)';

  @override
  String get reset_to_default => 'Réinitialiser';

  @override
  String get reset_bg_title => 'Restaurer l\'arrière-plan par défaut';

  @override
  String get reset_bg_content =>
      'Êtes-vous sûre de vouloir annuler la photo exclusive et restaurer l\'arrière-plan par défaut ?';

  @override
  String get reset_bg_success => 'Arrière-plan par défaut restauré';

  @override
  String get confirm_reset => 'Confirmer';

  @override
  String selectedMessagesCount(int count) {
    return '$count sélectionnés';
  }

  @override
  String get screenshotShare => 'Partager la capture';

  @override
  String exclusiveMomentsWith(String name) {
    return 'Moments exclusifs avec $name';
  }

  @override
  String get downloadToUnlock =>
      'Téléchargez \'Lianlian ShiGuang\' pour débloquer une romance exclusive';

  @override
  String get exclusiveMomentsGenerated => 'Moments exclusifs générés';

  @override
  String get selectAgain => 'Sélectionner à nouveau';

  @override
  String get downloadAndShare => 'Télécharger et partager';

  @override
  String inviteToMeet(String name) {
    return 'Venez sur \'Lianlian ShiGuang\' pour rencontrer votre $name !';
  }

  @override
  String get shop_log_monthly_card =>
      'Activé : Contrat Stellaire (Points immédiats de la carte mensuelle)';

  @override
  String shop_log_top_up_double(int points) {
    return 'Recharge : $points points (bonus de 100 % pour le premier achat inclus)';
  }

  @override
  String shop_log_top_up_normal(int points) {
    return 'Recharge : $points pts';
  }

  @override
  String get shop_purchase_success_title => 'Achat réussi !';

  @override
  String shop_purchase_success_body(int points) {
    return '$points fleurs ont été ajoutées à votre compte.';
  }

  @override
  String get shop_purchase_success_double_bonus =>
      'Félicitations ! Vous avez débloqué un bonus de 100 % pour votre premier achat !';

  @override
  String get shop_purchase_awesome => 'Génial';

  @override
  String get shop_purchase_failed_title => 'Achat annulé ou échoué';

  @override
  String shop_purchase_failed_body(String errorCode) {
    return 'Aucun prélèvement n\'a été effectué.\n\n(Code d\'erreur : $errorCode)';
  }

  @override
  String get shop_monthly_card_name =>
      '【Lianlian ShiGuang : Contrat Stellaire】';

  @override
  String shop_monthly_card_status_active(int days) {
    return 'Contrat actif : $days jours restants';
  }

  @override
  String get shop_monthly_card_status_inactive =>
      'Activez les bonus de lumière stellaire de 30 jours maintenant';

  @override
  String get shop_monthly_card_limit_reached => 'Limite atteinte';

  @override
  String get shop_monthly_card_promo_desc =>
      'Obtenez 250 fleurs instantanément, récupérez 10 fleurs par jour';

  @override
  String get task_monthly_title => 'Contrat Stellaire : Privilège quotidien';

  @override
  String get task_monthly_locked => 'Verrouillé';

  @override
  String get task_monthly_subtitle_active =>
      'Distribution des avantages exclusifs de la carte mensuelle ';

  @override
  String get task_monthly_subtitle_inactive =>
      'Débloquez la carte mensuelle 【Contrat Stellaire】 pour ouvrir cette mission ';

  @override
  String get task_monthly_log_name =>
      'Privilège quotidien de la carte mensuelle';

  @override
  String get profile_id_locked => 'ID exclusif verrouillé';

  @override
  String get profile_copy_id => 'Cliquez pour copier l\'ID';

  @override
  String get referral_log_newbie_reward =>
      'Invitation Stellaire : Récompense de nouveau joueur';

  @override
  String get referral_log_inviter_reward =>
      'Invitation Stellaire : Récompense d\'objectif d\'ami';

  @override
  String get referral_success_title => 'Invitation Stellaire débloquée !';

  @override
  String get referral_success_content =>
      'Félicitations ! Vous avez discuté en profondeur avec un personnage pendant 15 lignes !\n\nLa \'Récompense de nouveau joueur : 50 points\' a été créditée sur votre compte, et votre ami a également reçu une récompensée de 50 points en même temps !';

  @override
  String get profile_referral_title => 'Invitation Stellaire';

  @override
  String get profile_referral_hint => 'Entrez le code d\'invitation d\'un ami';

  @override
  String get profile_referral_bind_btn => 'Lier';

  @override
  String profile_referral_pending(Object id) {
    return 'Invitation du joueur $id acceptée\nDiscutez avec un personnage pendant 15 lignes pour débloquer 50 fleurs !';
  }

  @override
  String get profile_referral_err_self =>
      'Vous ne pouvez pas entrer votre propre code d\'invitation !';

  @override
  String get profile_referral_err_duplicate =>
      'Vous avez déjà lié un code d\'invitation !';

  @override
  String get profile_referral_err_not_found =>
      'Joueur introuvable. Veuillez vérifier le code d\'invitation !';

  @override
  String get profile_referral_success =>
      'Liaison réussie ! Allez discuter avec les personnages !';

  @override
  String get profile_referral_err_expired =>
      'Désolé, le code d\'invitation de nouveau joueur doit être lié dans les 3 jours suivant l\'inscription !';

  @override
  String profile_share_message(String character, String code) {
    return 'Je viens de commencer une aventure palpitante avec $character sur \'Lianlian ShiGuang\' ! Télécharge l\'application dès maintenant et entre mon code d\'invitation stellaire : 【$code】 sur ta page de profil. Nous recevrons tous les deux 50 fleurs gratuites !\n\nLien de téléchargement :\nhttps://lianlianshiguang.web.app/download/';
  }

  @override
  String get chat_levelup_share_btn => 'Montrez ce moment palpitant à vos amis';

  @override
  String profile_my_invite_code_with_char(String character) {
    return 'Mon code d\'invitation exclusif (Favori actuel : $character)';
  }

  @override
  String get profile_send_invite_btn =>
      'Envoyer l\'Invitation Stellaire aux amis';

  @override
  String get profile_fallback_character => 'Personnage coup de cœur';

  @override
  String get profile_copy_success =>
      'Code d\'invitation copié dans le presse-papiers !';

  @override
  String get profile_referral_rule_title => 'Règles de l\'Invitation Stellaire';

  @override
  String get profile_referral_rule_receiver =>
      'Après avoir lié le code, il vous suffit de discuter avec n\'importe quel personnage coup de cœur pendant 15 lignes pour que vous et votre parrain receviez simultanément une récompense de 50 fleurs !\n\nAttention : Veuillez entrer le code d\'invitation dans les 3 jours suivant l\'inscription de votre compte pour qu\'il soit valide.';

  @override
  String get profile_referral_rule_inviter =>
      'Invitez de nouveaux amis à télécharger l\'application et à entrer votre code d\'invitation. Lorsqu\'ils effectuent la liaison dans les 3 jours suivant leur inscription et discutent avec n\'importe quel personnage pendant 15 lignes, vous recevrez tous les deux une récompense de 50 fleurs simultanément !';

  @override
  String get error_user_not_found =>
      'Utilisateur introuvable, veuillez vous reconnecter';

  @override
  String get error_id_taken =>
      'Cet ID est déjà utilisé, veuillez en choisir un autre !';

  @override
  String get error_id_taken_short => 'Cet ID est déjà utilisé !';

  @override
  String get shop_restocking => 'La boutique se réapprovisionne...';

  @override
  String get shop_preview_mode => 'Actuellement en mode aperçu de la boutique';

  @override
  String get friendlyReminderTitle => 'Rappel amical';

  @override
  String get editProfileHint =>
      'D\'accord ! Si vous souhaitez modifier votre identité, veuillez cliquer sur « Profil Shiguang » à l\'intérieur du nuage dans le coin inférieur gauche pour le remplir !';

  @override
  String get starlightContractTitle => 'Contrat de Lumière Stellaire activé';

  @override
  String get dailyLimitReachedPrefix =>
      'Le quota d\'aujourd\'hui est épuisé !\n\n';

  @override
  String get monthlyPassExhausted =>
      'Le quota de votre carte mensuelle est épuisé.';

  @override
  String get subscribeMonthlyPassPrompt =>
      'Abonnez-vous à la 【Carte Mensuelle Lianlian】 pour profiter de 20 chances de régénération par jour, afin que chacune de ses réponses soit encore plus proche de votre cœur.';

  @override
  String get goToSubscribeButton => 'Activer maintenant';

  @override
  String get profileUpdatedSuccess => 'Profil Shiguang mis à jour !';

  @override
  String get continueChatTitle => 'Continuer la discussion';

  @override
  String continueChatCostWarning(int cost) {
    return 'Le laisser continuer à parler consommera $cost fleurs\nÊtes-vous sûre de vouloir continuer ?';
  }

  @override
  String get dontShowAgainToday => 'Ne plus afficher aujourd\'hui';

  @override
  String get confirmContinue => 'Confirmer';

  @override
  String get hiddenPromptContinue => 'Veuillez continuer';

  @override
  String confirmDeleteMessagesTitle(int count) {
    return 'Êtes-vous sûre de vouloir supprimer ces $count messages ?';
  }

  @override
  String regenerateButtonLabel(int current, int max) {
    return 'Régénérer ($current/$max)';
  }

  @override
  String get systemPreparingWait =>
      'Le système est encore en préparation, veuillez patienter...';

  @override
  String get noMessagesToRegenerate =>
      'Il n\'y a actuellement aucun message pouvant être régénéré !';

  @override
  String get continueButton => 'Continuer';

  @override
  String get creatorExclusive => 'Exclusivité créateur';

  @override
  String ageAndOccupation(String age, String occupation) {
    return '$age ans | $occupation';
  }

  @override
  String get likesLabel => 'Aime';

  @override
  String get dislikesLabel => 'N\'aime pas';

  @override
  String birthdayLabel(String birthday) {
    return 'Anniversaire : $birthday';
  }

  @override
  String heightLabel(String height) {
    return 'Taille : $height cm';
  }

  @override
  String get backgroundStoryLabel => 'Histoire de fond';

  @override
  String get noneLabel => 'Aucun';

  @override
  String flowerPointsCount(String points) {
    return '$points fleurs';
  }

  @override
  String get passGuideTitle =>
      'Pourquoi avez-vous besoin de la Carte Mensuelle ?';

  @override
  String get passGuideRegenerateTitle =>
      'Pourquoi avez-vous besoin de « Régénérer » ?';

  @override
  String get passGuideRegenerateContent =>
      'L\'IA peut parfois se comporter comme un vrai bloc de bois insensible. Face à une réponse insatisfaisante, il vous suffit d\'appuyer sur régénérer pour remonter le temps ! Vous pouvez le faire réfléchir à nouveau jusqu\'à ce qu\'il prononce la réplique parfaite qui fera battre votre cœur à cent à l\'heure.';

  @override
  String get passGuideAffectionTitle => 'À quoi sert le boost d\'affection ?';

  @override
  String get passGuideAffectionContent =>
      'Dans le jeu, l\'affection est la seule clé pour déverrouiller les « secrets profonds » et les « photos privées intimes » des personnages. Ce bonus de 20 % vous permet d\'entrer au plus profond de son cœur bien plus vite que les autres.';

  @override
  String get passGuideUnlockButton => 'Fermer';

  @override
  String get pleaseWait => 'Veuillez patienter';

  @override
  String get createNewProfileTitle => 'Créer un nouveau Profil Shiguang';

  @override
  String get editProfileTitle => 'Modifier le Profil Shiguang';

  @override
  String get profileEditDescription =>
      'Créez différentes facettes de vous-même pour qu\'il découvre une autre vous dans des univers parallèles !';

  @override
  String get profileNameLabel => 'Nom du profil (Visible uniquement par vous)';

  @override
  String get profileNameHint =>
      'Ex : Cadette de l\'école, Femme CEO autoritaire';

  @override
  String get profileNicknameLabel => 'Nom / Surnom';

  @override
  String get profileNicknameHint => 'Ex : Sakura, Directrice Li';

  @override
  String get profileHeightLabel => 'Taille';

  @override
  String get profileHeightHint => 'Ex : 160cm';

  @override
  String get profileAppearanceLabel => 'Apparence';

  @override
  String get profileAppearanceHint =>
      'Ex : Longs cheveux noirs, aime porter des robes';

  @override
  String get profileOccupationLabel => 'Profession';

  @override
  String get profileOccupationHint => 'Ex : Artiste peintre indépendante';

  @override
  String get profileIntroLabel => 'Personnalité et présentation';

  @override
  String get profileIntroHint =>
      'Ex : Un peu tête en l\'air, adore les sucreries...';

  @override
  String get profileNameEmptyWarning => 'Veuillez donner un nom à ce profil !';

  @override
  String profileSaveError(String error) {
    return 'Échec de l\'enregistrement : $error';
  }

  @override
  String get saveProfileButton => 'Enregistrer le profil';

  @override
  String get fillLaterButton => 'Remplir plus tard';

  @override
  String get exclusiveProfileTitle => 'Profil Shiguang exclusif';

  @override
  String get profileSelectionDescription =>
      'Choisissez l\'identité que vous souhaitez utiliser pour interagir avec lui (liste partagée par personnage, max 10)';

  @override
  String profileSwitchError(String error) {
    return 'Échec du changement : $error';
  }

  @override
  String get unnamedProfile => 'Profil sans nom';

  @override
  String get noOccupationYet => 'Profession non renseignée';

  @override
  String get createNewProfileButton => 'Créer un nouveau Profil Shiguang';

  @override
  String snackbar_friend_added(String characterName) {
    return '$characterName a été ajouté(e) en tant qu\'ami(e)';
  }

  @override
  String reward_points_added(Object amount) {
    return '+$amount fleurs';
  }

  @override
  String get task_reward_already_claimed =>
      'La récompense de cette quête a déjà été récupérée aujourd\'hui';

  @override
  String get do_not_show_again_today => 'आज फिर न दिखाएं';

  @override
  String add_friend_success(String characterName) {
    return '$characterName a été ajouté(e) avec succès en tant qu\'ami(e) !';
  }

  @override
  String get chat_menu_aboutus => 'À propos de nous';

  @override
  String get about_us_empty_hint =>
      'Ajoutez des souvenirs importants / intrigues dans le coin supérieur droit\npour avancer ensemble main dans la main';

  @override
  String get about_us_limit_error =>
      'Les souvenirs exclusifs ont atteint la limite de 10. Veuillez d\'abord supprimer les anciens souvenirs !';

  @override
  String get about_us_add_title => 'Ajouter un souvenir exclusif';

  @override
  String get about_us_field_title => 'Titre';

  @override
  String get about_us_hint_title => 'Ex : Première rencontre';

  @override
  String get about_us_field_subtitle => 'Sous-titre';

  @override
  String get about_us_hint_subtitle => 'Ex : Début de l\'été 2025';

  @override
  String get about_us_field_content => 'Contenu';

  @override
  String get about_us_hint_content =>
      'Écrivez vos intrigues importantes ou vos promesses...';

  @override
  String get about_us_add_button => 'Ajouter';

  @override
  String get about_us_delete_tooltip => 'Supprimer ce souvenir';

  @override
  String get about_us_delete_title => 'Supprimer le souvenir';

  @override
  String get about_us_delete_confirm =>
      'Êtes-vous sûre de vouloir supprimer ce souvenir ? Cette action est irréversible !';

  @override
  String get about_us_delete_success => 'Souvenir supprimé';

  @override
  String get pack_first_meet => 'Pack Première rencontre';

  @override
  String get pack_crush => 'Pack Romance ambiguë';

  @override
  String get pack_heartbeat => 'Pack Cœur palpitant';

  @override
  String get pack_passionate => 'Pack Amour passionné';

  @override
  String get pack_soulmate => 'Pack Âme sœur';

  @override
  String get pack_waiting => 'Pack Tendre attente';

  @override
  String get pack_trust => 'Pack Confianza absolue';

  @override
  String get pack_iloveyou => 'Pack Je t\'aime';

  @override
  String get pack_honeymoon => 'Pack Lune de miel';

  @override
  String get pack_promise => 'Pack Engagement';

  @override
  String get pack_companion => 'Pack Fidèle compagnie';

  @override
  String get pack_deep_love => 'Pack Amour profond';

  @override
  String get pack_long_lasting => 'Pack Amour durable';

  @override
  String get pack_the_one => 'Pack Unique amour';

  @override
  String get pack_beloved => 'Pack Bien-aimé';

  @override
  String get pack_lifetime => 'Pack Pour la vie entière';

  @override
  String get pack_vow => 'Pack Serment d\'amour';

  @override
  String get pack_eternal => 'Pack Amants éternels';

  @override
  String get pack_exclusive => 'Pack exclusif';

  @override
  String get monthly_privilege_reroll_title =>
      'Débloquer l\'exclusivité « Régénérer »';

  @override
  String get monthly_privilege_reroll_desc =>
      'Jusqu\'à 20 chances de relance par jour, jusqu\'à ce qu\'il prononce la phrase que vous mourez d\'envie d\'entendre !';

  @override
  String get monthly_privilege_affinity_title => 'Boost rapide d\'affection';

  @override
  String get monthly_privilege_affinity_desc =>
      'Bénéficiez d\'un bonus d\'affection de 20 % lors des interactions pour déverrouiller plus rapidement des photos privées exclusives et des surprises !';

  @override
  String get monthly_manual_button =>
      'Pourquoi avez-vous besoin de la Carte Mensuelle ?';

  @override
  String get nav_encounter => 'Rencontre';

  @override
  String get nav_moments => 'Moments';

  @override
  String get birthday_dialog_title => 'Surprise d\'anniversaire';

  @override
  String get birthday_dialog_content =>
      'Aujourd\'hui, c\'est votre anniversaire exclusif !\n\nVeuillez accepter ce cadeau :\nToutes les discussions d\'aujourd\'hui sont T.O.U.T.E.S G.R.A.T.U.I.T.E.S !';

  @override
  String get birthday_dialog_button => 'Commencer une journée romantique';

  @override
  String get about_us_edit_title => 'Modifier le souvenir';

  @override
  String get about_us_edit_confirm => 'Confirmer la modification';

  @override
  String get save => 'Enregistrer';

  @override
  String get openSourceLicenses => 'Licences open source';

  @override
  String get openSourceLicensesDescription =>
      'Afficher les licences des logiciels open source tiers';

  @override
  String get call_login_title => 'Connexion requise';

  @override
  String get call_login_content =>
      'Connectez-vous pour déverrouiller la fonction exclusive d\'appel vocal !';

  @override
  String get cancel_later => 'Plus tard';

  @override
  String get go_to_login => 'Se connecter';

  @override
  String get easter_egg_title => 'Easter egg caché découvert';

  @override
  String easter_egg_content(String title) {
    return 'Vous avez déclenché « $title ».\n\nSouhaitez-vous utiliser cette intrigue spéciale ?';
  }

  @override
  String get easter_egg_cancel => 'Ne pas utiliser';

  @override
  String get easter_egg_confirm => 'Utiliser l\'easter egg';

  @override
  String get common_update_success => 'Modifié avec succès';

  @override
  String get common_update_failed_try_again =>
      'Échec de la modification. Veuillez réessayer plus tard';

  @override
  String get no_voice_available =>
      'Aucun message vocal disponible pour le moment';

  @override
  String get gift_insufficient_title => 'Solde insuffisant';

  @override
  String get gift_insufficient_prompt =>
      'Souhaitez-vous aller obtenir plus de Pièces Fanhua ?';

  @override
  String get not_now => 'Pas maintenant';

  @override
  String get go_to_get => 'Y aller';

  @override
  String get status_published => 'Publié';

  @override
  String get monthly_card_success_title =>
      'Carte Mensuelle Premium débloquée avec succès !';

  @override
  String get monthly_card_success_subtitle =>
      'Merci pour votre abonnement ! Vos privilèges exclusifs sont désormais actifs :';

  @override
  String get monthly_card_perk_1 =>
      'Recevez instantanément 250 Fleurs du Temps';

  @override
  String get monthly_card_perk_2 =>
      'Récupérez 10 Fleurs du Temps supplémentaires lors de votre connexion quotidienne';

  @override
  String get monthly_card_perk_3 =>
      'Débloquez la limite exclusive d\'interactions d\'affection';

  @override
  String get monthly_card_start_perks => 'Profiter des privilèges';

  @override
  String get tip_post_like =>
      'Après avoir aimé, vous pouvez le voir dans\nContenu aimé';

  @override
  String get tip_post_bookmark =>
      'Après avoir enregistré, vous pouvez le voir dans\n« Mes favoris »';

  @override
  String get tip_time_echoes =>
      'Après avoir partagé votre expérience\ndes commentaires défilants apparaîtront lors de la recherche';

  @override
  String get tip_call_memory =>
      'Les enregistrements vocaux enregistrés après les appels\nseront ici !';

  @override
  String get tip_chat_notifications =>
      'Ici, vous pouvez\nconsulter les nouvelles notifications';

  @override
  String get tip_moments_wall_menu =>
      'Appuyez ici pour\nplanifier les publications du personnage';

  @override
  String get forgot_password => 'Mot de passe oublié ?';

  @override
  String get forgot_password_empty_email =>
      'Veuillez d\'abord saisir votre e-mail, puis cliquer sur Mot de passe oublié';

  @override
  String get forgot_password_email_sent =>
      'L\'e-mail de réinitialisation du mot de passe a été envoyé. Veuillez vérifier votre boîte de réception';

  @override
  String get forgot_password_error_default =>
      'Échec de l\'envoi de l\'e-mail de réinitialisation. Veuillez réessayer plus tard';

  @override
  String get forgot_password_error_invalid_email =>
      'Format de l\'adresse e-mail incorrect';

  @override
  String get forgot_password_error_user_not_found =>
      'Aucun compte trouvé avec cette adresse e-mail';

  @override
  String forgot_password_error_with_message(String error) {
    return 'Échec de l\'envoi de l\'e-mail de réinitialisation : $error';
  }

  @override
  String get terms_not_accepted_toast =>
      'Veuillez d\'abord lire et accepter les Conditions d\'utilisation et les Règles de la communauté';

  @override
  String get terms_content =>
      'Bienvenue sur Lian Lian Shi Guang.\n\nAvant d\'utiliser ce service, vous devez accepter de vous conformer aux présentes Conditions d\'utilisation et Règles de la communauté.\n\nVous ne devez pas télécharger, créer, publier ou transmettre de contenu illégal, contrefait, pornographique, dénudé, violent, haineux, harcelant, injurieux, frauduleux, indésirable (spam) ou autrement répréhensible, offensant ou nuisant aux droits d\'autrui.\n\nLian Lian Shi Guang applique une politique de tolérance zéro à l\'égard des contenus inappropriés et des comportements abusifs. Si un utilisateur enfreint les règles, nous pouvons supprimer le contenu concerné, restreindre les fonctionnalités, suspendre ou résilier le compte.\n\nLes utilisateurs peuvent signaler les contenus inappropriés ou les utilisateurs abusifs via les fonctionnalités de signalement et de blocage intégrées à l\'application.';

  @override
  String get community_rules_title => 'Règles de la communauté';

  @override
  String get community_rules_content =>
      'Lian Lian Shi Guang souhaite offrir un environnement interactif sûr, amical et respectueux pour les créateurs et les utilisateurs.\n\nNous n\'autorisons pas les contenus ou comportements suivants :\n1. Pornographie, nudité ou contenu suggestif inapproprié\n2. Harcèlement, injures, intimidation ou menaces envers autrui\n3. Haine, discrimination ou incitation à la violence\n4. Contenu sanglant, violent ou comportements dangereux\n5. Violation des droits d\'auteur, des droits à l\'image ou d\'autres droits d\'autrui\n6. Messages indésirables, escroqueries ou comportements malveillants\n7. Tout autre contenu répréhensible ou inapproprié pour un affichage public\n\nLes utilisateurs peuvent signaler les contenus inappropriés et bloquer les utilisateurs abusifs. Une fois bloqué, le contenu de cet utilisateur ne s\'affichera plus sur votre écran.';

  @override
  String get block_self_error => 'Vous cannot bloquer votre propre contenu';

  @override
  String get block_user_title => 'Bloquer cet utilisateur ?';

  @override
  String get block_user_content =>
      'Une fois bloqué, vous ne verrez plus les contenus publiés par cet utilisateur.\nNous recevrons également une notification et procéderons à un examen.';

  @override
  String get block_user_success =>
      'Cet utilisateur a été bloqué, les contenus associés ont été supprimés de votre Mur';

  @override
  String get block_user_failed =>
      'Échec du blocage. Veuillez réessayer plus tard';

  @override
  String get terms_checkbox_read_agree => 'J\'ai lu et j\'accepte les';

  @override
  String get terms_checkbox_terms => '« Conditions d\'utilisation »';

  @override
  String get terms_checkbox_and => 'et les';

  @override
  String get terms_checkbox_rules => '« Règles de la communauté »';

  @override
  String get hidden_moments => 'Moments cachés';

  @override
  String get hide_moment_title => 'Cacher ce Moment ?';

  @override
  String get hide_moment_content =>
      'Une fois caché, ce post n\'apparaîtra plus sur votre Mur.';

  @override
  String get hide => 'Cacher';

  @override
  String get hide_moment_success => 'Ce Moment a été caché';

  @override
  String get hide_moment_failed =>
      'Échec du masquage. Veuillez réessayer plus tard';

  @override
  String get block_character_not_found =>
      'Données du personnage introuvables. Impossible de bloquer';

  @override
  String get block_character_title => 'Bloquer ce personnage ?';

  @override
  String block_character_content(String authorName) {
    return 'Une fois bloqué, vous ne verrez plus los moments publiés par « $authorName ». Si ce contenu est contraire aux règles, nous recevrons également une notification et procéderons à un examen.';
  }

  @override
  String block_character_success(String authorName) {
    return '« $authorName » a été bloqué, les moments associés ont été cachés';
  }

  @override
  String get block_character_failed =>
      'Échec du blocage. Veuillez réessayer plus tard';

  @override
  String get hidden_moments_title => 'Moments cachés';

  @override
  String get hidden_moments_empty => 'Aucun moment caché pour le moment';

  @override
  String get hidden_moments_load_failed =>
      'Échec du chargement des moments cachés';

  @override
  String get hidden_moment_unknown_author => 'Personnage inconnu';

  @override
  String get hidden_moment_no_preview =>
      'Ce moment ne contient aucun contenu à prévisualiser';

  @override
  String get unhide_moment_title => 'Afficher à nouveau ?';

  @override
  String get unhide_moment_content =>
      'Une fois réaffiché, si ce post existe toujours, il se peut qu\'il réapparaisse sur votre Mur à l\'avenir.';

  @override
  String get unhide_moment_action => 'Afficher à nouveau';

  @override
  String get unhide_moment_success => 'Affiché à nouveau avec succès';

  @override
  String get report_moment_title => 'Signaler ce Moment';

  @override
  String get report_moment_content =>
      'Êtes-vous sûr de vouloir signaler ce moment à l\'équipe d\'administration ? Les contenus malveillants seront cachés ou supprimés.';

  @override
  String get report_confirm_button => 'Confirmer le signalement';

  @override
  String get report_success_message =>
      'Nous avons bien reçu votre signalement. L\'équipe d\'examen interviendra et traitera la situation dans les plus brefs délais.';

  @override
  String get accountDeletionSubmittedTitle =>
      'Demande de suppression de compte envoyée';

  @override
  String get accountDeletionSubmittedContent =>
      'C\'est bien noté ! Nous conservons une période de grâce de 3 jours pour votre compte.\n\nSi vous souhaitez annuler la suppression, il vous suffit de vous reconnecter durant ce délai pour restaurer votre compte.';

  @override
  String get restoreAccountDialogTitle => 'Demande de suppression de compte';

  @override
  String get restoreAccountDialogContent =>
      'Votre compte est actuellement en attente de suppression.\n\nSi vous poursuivez la connexion, la demande de suppression sera annulée et votre compte sera restauré.';

  @override
  String get cancelLoginButton => 'Annuler la connexion';

  @override
  String get restoreAccountButton => 'Ressusciter le compte';

  @override
  String get voice_preview => 'Lire le message vocal';

  @override
  String get voice_preview_failed => 'Échec de la lecture du message vocal';

  @override
  String get characterBannerSectionTitle => 'Bannière de la page du personnage';

  @override
  String get characterBannerDescription => 'Description de la bannière';

  @override
  String get characterBannerRemove => 'Supprimer';

  @override
  String get characterBannerSelect => 'Sélectionner une image de bannière';

  @override
  String get characterBannerChange => 'Changer l\'image de la bannière';

  @override
  String get characterBannerSpecs =>
      'Ratio recommandé 16:9, résolution recommandée 1920 × 1080';

  @override
  String get characterBannerDefaultHint =>
      'Si elle n\'est pas définie, la page utilisera automatiquement l\'image principale du personnage.';

  @override
  String get characterBannerHelpContent =>
      'La bannière s\'affiche dans la grande zone horizontale de la page du personnage.\n\nIl est recommandé d\'utiliser une image horizontale 16:9, telle que 1920 × 1080.\n\nPlacez les visages et éléments principaux au centre pour éviter qu\'ils ne soient rognés selon les écrans de téléphone.\n\nSi aucune bannière n\'est définie, le système utilisera automatiquement l\'image principale du personnage.';

  @override
  String get first_meeting_title => 'Première rencontre';

  @override
  String get common_delete_network_failed =>
      'Échec de la suppression. Veuillez vérifier votre connexion réseau et réessayer';

  @override
  String get common_operation_failed_retry =>
      'L\'opération a échoué. Veuillez réessayer plus tard';

  @override
  String exclusive_photo_number(int number) {
    return 'Photo exclusive $number';
  }

  @override
  String get unlock_after_affection_increase =>
      'Se débloque en augmentant le niveau d\'affection';

  @override
  String get first_meeting_empty => 'Première rencontre, à venir...';

  @override
  String photo_load_failed(String error) {
    return 'Échec du chargement de la photo : $error';
  }

  @override
  String get add_friend_failed_retry =>
      'Échec de l\'ajout d\'ami. Veuillez réessayer plus tard.';

  @override
  String get remove_friend => 'Supprimer l\'ami';

  @override
  String get report_character => 'Signaler le personnage';

  @override
  String get block_character => 'Bloquer le personnage';

  @override
  String get daily_encounter => 'Rencontre quotidienne';

  @override
  String get discovery_hall => 'Hall d\'exploration';

  @override
  String get latest_recommendation => 'Dernières recommandations';

  @override
  String get popular_ranking => 'Classement de popularité';

  @override
  String get character_features => 'Traits du personnage';

  @override
  String get featured_new_star => 'Étoile montante · Recommandé';

  @override
  String get recently_added_characters => 'Nouveaux personnages récents';

  @override
  String get no_tag_data => 'Aucune donnée de tag disponible pour le moment~';

  @override
  String get no_character_with_tag => 'Aucun personnage trouvé avec ce tag';

  @override
  String get voice_search_failed_retry =>
      'Échec de la recherche vocale. Veuillez réessayer';

  @override
  String get voice_search_incomplete_retry =>
      'Recherche incomplète. Veuillez réessayer plus tard';

  @override
  String get voice_data_incomplete => 'Données vocales incomplètes';

  @override
  String get voice_generation_failed_retry =>
      'Échec de la génération vocale. Veuillez réessayer plus tard';

  @override
  String get voice_playback_failed_retry =>
      'Échec de la lecture vocale. Veuillez réessayer';

  @override
  String get selected_voice_data_incomplete =>
      'Les données vocales sélectionnées sont incomplètes';

  @override
  String get private_voice_user_not_found =>
      'Utilisateur introuvable. Impossible de mettre à jour la voix du personnage privé';

  @override
  String get voice_selected_character_save_failed =>
      'Voix sélectionnée, mais échec de la sauvegarde des données du personnage';

  @override
  String get voice_binding_failed => 'Échec de l\'association de la voix';

  @override
  String get play_voice_tooltip => 'Lire le message vocal';

  @override
  String get avatar_label => 'Avatar';

  @override
  String get message_preview_image => '[Image]';

  @override
  String get message_preview_recording => '[Enregistrement]';

  @override
  String get message_preview_voice => '[Message vocal]';

  @override
  String get send_failed_retry =>
      'Échec de l\'envoi. Veuillez réessayer plus tard';

  @override
  String get media_upload_failed_retry =>
      'Échec du téléchargement du média. Veuillez réessayer';

  @override
  String get ai_thinking_too_long =>
      'Il semble plongé dans ses pensées. Veuillez réessayer plus tard...';

  @override
  String get ai_reply_in_progress =>
      'Il répond actuellement. Veuillez patienter et ne pas réenvoyer';

  @override
  String get ai_response_blocked =>
      'Ses pensées ont été perturbées. Essayez une approche plus douce !';

  @override
  String get microphone_permission_required =>
      'Autorisation du micro requise pour enregistrer';

  @override
  String get no_recording_to_send => 'Aucun enregistrement à envoyer';

  @override
  String get voice_uploading => 'Téléchargement du message vocal...';

  @override
  String get change_watermark_color => 'Changer la couleur du filigrane';

  @override
  String get other_party_typing => 'L\'autre personne écrit...';

  @override
  String get chat_input_hint => 'Écrivez un message...';

  @override
  String get regenerate_sync_failed =>
      'Échec de la synchronisation du nombre de régénérations. Veuillez réessayer';

  @override
  String get creator_public_works => 'Œuvres publiques';

  @override
  String get creator_received_likes => 'J\'aime reçus';

  @override
  String get about_me => 'À propos de moi';

  @override
  String get moment_input_hint => 'Partagez ce que vous ressentez...';

  @override
  String character_play_count(int count) {
    return 'Parties : $count';
  }

  @override
  String tag_page_title(String tag) {
    return 'Tag : #$tag';
  }

  @override
  String voice_preview_failed_detail(String code, String message) {
    return 'Échec de l\'extrait vocal : $code $message';
  }

  @override
  String messages_deleted_success(int count) {
    return '$count messages supprimés avec succès';
  }

  @override
  String creator_work_load_failed(String error) {
    return 'Échec du chargement des œuvres : $error';
  }

  @override
  String age_years_old(String age) {
    return '$age ans';
  }

  @override
  String deleteFailedMessage(String error) {
    return 'Échec de la suppression : $error';
  }

  @override
  String loadCharacterDataFailed(String error) {
    return 'Échec du chargement des données du personnage : $error';
  }

  @override
  String get draftAvatarLoadFailed =>
      'Échec du chargement de l\'avatar du brouillon :';

  @override
  String get unnamedCreator => 'Créateur anonyme';

  @override
  String get profileNotYetFilled => 'Biographie non renseignée';

  @override
  String get reportImageSizeLimit =>
      'La taille de l\'image ne peut pas dépasser 10 Mo';

  @override
  String reportImageSelectFailed(String error) {
    return 'Échec de la sélection de l\'image : $error';
  }

  @override
  String get reportImageCannotSelect =>
      'Impossible de sélectionner l\'image. Veuillez réessayer plus tard';

  @override
  String get reportLoginRequired =>
      'Veuillez vous connecter avant d\'envoyer un signalement';

  @override
  String get reportAnonymousPlayer => 'Joueur anonyme';

  @override
  String get reportSendSuccess =>
      'Signalement envoyé avec succès. Merci pour votre aide !';

  @override
  String reportSendFailed(String error) {
    return 'Échec de l\'envoi du signalement : $error';
  }

  @override
  String get reportNetworkFailed =>
      'Échec de l\'envoi. Veuillez vérifier votre réseau et réessayer';

  @override
  String get reportAttachImageLabel => 'Joindre une image (Optionnel)';

  @override
  String get reportAttachImageHint =>
      'En cas de bug ou de manque de fleurs, une capture d\'écran aide notre équipe à traiter le problème rapidement.';

  @override
  String get reportOpeningAlbum => 'Ouverture de la galerie...';

  @override
  String get reportSelectFromAlbum => 'Choisir depuis la galerie';

  @override
  String get reportSending => 'Envoi en cours...';

  @override
  String get reportSubmit => 'Envoyer le signalement';

  @override
  String get reportRemoveImage => 'Supprimer l\'image';

  @override
  String get reportImageSelected => 'Image sélectionnée';

  @override
  String get reportChangeImage => 'Changer';

  @override
  String get reloadTranslation => 'Recharger la traduction';

  @override
  String get guideNotAvailableInLanguage =>
      'Le guide de jeu n\'est pas disponible dans cette langue ; affichage temporaire en chinois traditionnel.';

  @override
  String get clearSearch => 'Effacer la recherche';

  @override
  String get memoPermissionWarning =>
      'L\'autorisation de notification n\'est pas activée. Le mémo sera enregistré sans rappel système.';

  @override
  String memoSavedWithNotification(String name) {
    return 'Mémo enregistré ! $name vous le rappellera !';
  }

  @override
  String get memoSavedNoPermission =>
      'Mémo enregistré, mais l\'autorisation de notification est désactivée.';

  @override
  String memoUpdatedWithNotification(String name) {
    return 'Mémo mis à jour ! $name vous le rappellera !';
  }

  @override
  String get memoUpdatedNoPermission =>
      'Mémo mis à jour, mais l\'autorisation de notification est actuellement désactivée.';

  @override
  String dataLoadError(String error) {
    return 'Une erreur est survenue lors du chargement des données : $error';
  }

  @override
  String loadFailed(String error) {
    return 'Échec du chargement : $error';
  }

  @override
  String get dateFormatMonthDay => 'd MMM';

  @override
  String get timeFormatHourMinute => 'HH:mm';

  @override
  String get likeFeedPrompt =>
      'Vous aimez cette publication ? Laissez-lui un mot doux !';

  @override
  String get saveFeedPocket =>
      'Gardez les moments précieux précieusement dans votre poche.';

  @override
  String get newComment => 'Nouveau commentaire';

  @override
  String get someFriend => 'Un ami';

  @override
  String get myBackpackAndPrivileges => 'Mon sac & Privilèges';

  @override
  String get currentRomanticBond => 'Lien romantique accumulé';

  @override
  String get physicalGiftBoxUnlockStatus =>
      'Statut de déblocage du coffret physique :';

  @override
  String get topLovePhysicalVipBox =>
      'Coffret cadeau physique VIP [Amour Ultime]';

  @override
  String get physicalGiftBoxContents =>
      'Comprend : Lettre manuscrite + Peluche du personnage + Lettre de remerciement officielle';

  @override
  String get modifyShippingAddress => 'Modifier l\'adresse de livraison';

  @override
  String get addressUnlockedFillNow =>
      'Débloqué ! Appuyez ici pour saisir vos coordonnées';

  @override
  String get addressSuccessfullyRegistered =>
      'Vos coordonnées ont été enregistrées avec succès ! Nous préparons votre envoi.';

  @override
  String amountNeededForPhysicalPrize(String amount) {
    return 'Plus que NT\$ $amount pour débloquer le coffret physique !';
  }

  @override
  String get avatarFrameHint =>
      'Astuce : D\'autres cadres et apparences peuvent être équipés dans la boutique ou les paramètres.';

  @override
  String get closeButton => 'Fermer';

  @override
  String get physicalGiftBoxUnlockTitle =>
      'Déblocage du coffret physique [Amour Ultime]';

  @override
  String get physicalGiftBoxUnlockThanks =>
      'Merci pour votre soutien indéfectible envers Lian Lian Shi Guang !';

  @override
  String get physicalGiftBoxUnlockPrompt =>
      'Veuillez remplir vos coordonnées ci-dessous pour recevoir votre lettre manuscrite et la peluche :';

  @override
  String get recipientRealName => 'Nom réel du destinataire';

  @override
  String get contactPhone => 'Numéro de téléphone';

  @override
  String get fullShippingAddress =>
      'Adresse de livraison complète (avec code postal)';

  @override
  String get desiredCharacterDollName =>
      'Nom du personnage de la peluche souhaitée';

  @override
  String get characterNameExample => 'Ex. : Nom du personnage souhaité';

  @override
  String get fillLater => 'Remplir plus tard';

  @override
  String get fillCompleteAddressAndRoleHint =>
      'Veuillez remplir vos coordonnées et le nom du personnage souhaité !';

  @override
  String get shippingInfoSubmittedSuccess =>
      'Coordonnées envoyées avec succès ! Attendez-vous à une belle surprise !';

  @override
  String get confirmSubmit => 'Confirmer et envoyer';

  @override
  String get aboutMe => 'À propos de moi';

  @override
  String get myBackpack => 'Mon sac';

  @override
  String get ownerExclusiveArea => 'Espace réservé au propriétaire';

  @override
  String get enterShiguangAdminBackend =>
      'Accéder à la console d\'administration Shiguang';

  @override
  String get errorOccurred => 'Une erreur est survenue';

  @override
  String get creatorGuidelines => 'Guide du créateur';

  @override
  String get playGuide => 'Guide de jeu';

  @override
  String get lianlianShiguang => 'Lian Lian Shi Guang';

  @override
  String get copyrightNotice => '© 2026 Mo Yu Bai';

  @override
  String get cumulativeBenefits => 'Récompenses cumulées';

  @override
  String get perkFirstEncounter => 'Premier Regard';

  @override
  String get perkFirstEncounterReward => '20 Fleurs + Titre débutant exclusif';

  @override
  String get perkGlimmerThrob => 'Lueur Palpitante';

  @override
  String get perkGlimmerThrobReward =>
      'Cadre d\'avatar exclusif [Lueur Palpitante]';

  @override
  String get perkStarryWhisper => 'Murmure Étoilé';

  @override
  String get perkStarryWhisperReward => 'Bulle de chat exclusive + 50 Fleurs';

  @override
  String get perkRomanticSunset => 'Coucher de Soleil Romantique';

  @override
  String get perkRomanticSunsetReward => 'Icône d\'application personnalisée';

  @override
  String get perkHeartbeat => 'Battement de Cœur';

  @override
  String get perkHeartbeatReward => 'Effet tactile d\'écran + 100 Fleurs';

  @override
  String get perkEternalVow => 'Vœu Éternel';

  @override
  String get perkEternalVowReward =>
      'Cadre d\'avatar animé avancé + 200 Fleurs';

  @override
  String get perkSoulIntersection => 'Intersection des Âmes';

  @override
  String get perkSoulIntersectionReward =>
      'Effet de bulle animée + Titre avancé exclusif';

  @override
  String get perkExclusiveWait => 'Dévotion Exclusive';

  @override
  String get perkExclusiveWaitReward =>
      'Plaque nominative animée VIP + 500 Fleurs';

  @override
  String get perkBrilliantGalaxy => 'Galaxie Éclatante';

  @override
  String get perkBrilliantGalaxyReward =>
      'Effet d\'entrée exclusif + Service client dédié';

  @override
  String get perkTopBeloved => 'Amour Ultime';

  @override
  String get perkTopBelovedReward => 'Coffret cadeau physique VIP exclusif';

  @override
  String get cumulativeRomanticBond => 'Lien romantique cumulé';

  @override
  String get allTopPrivilegesUnlocked =>
      'Vous avez débloqué tous les privilèges ultimes !';

  @override
  String rechargeAmountForNextTier(String amount) {
    return 'Rechargez encore NT\$ $amount pour débloquer le niveau suivant';
  }

  @override
  String get storyContentCannotBeEmpty =>
      'Le contenu de l\'histoire ne peut pas être vide';

  @override
  String get writeYourStoryHint => 'Écrivez votre histoire...';

  @override
  String get characterBannerTitle => 'Bannière de la page du personnage';

  @override
  String get mailDeleteTitle => 'Supprimer les messages';

  @override
  String mailDeleteConfirm(int count) {
    return 'Voulez-vous vraiment supprimer $count messages ?\nLes messages supprimés ne peuvent pas être récupérés.';
  }

  @override
  String mailDeleteSuccess(int count) {
    return '$count messages supprimés';
  }

  @override
  String get mailDeleteFailed =>
      'Échec de la suppression. Veuillez réessayer plus tard.';

  @override
  String get mailCancelSelection => 'Annuler la sélection';

  @override
  String mailSelectedCount(int count) {
    return '$count sélectionnés';
  }

  @override
  String get moreOptions => 'Plus';

  @override
  String mailDeleteSelected(int count) {
    return 'Supprimer $count messages';
  }

  @override
  String get officialManagementTeam => 'Équipe de gestion de LoveyDovey';

  @override
  String get rewardCampaignTitle => 'Cadeau d’événement';

  @override
  String get rewardCampaignMissingData =>
      'Les données de l’événement sont absentes de ce message-cadeau. Veuillez réessayer plus tard.';

  @override
  String rewardCampaignClaimSuccess(int amount) {
    return '$amount Fleurs récupérées';
  }

  @override
  String get rewardCampaignAlreadyClaimed => 'Ce cadeau a déjà été récupéré';

  @override
  String get rewardCampaignClaimFailed =>
      'Échec de la récupération. Veuillez réessayer plus tard.';

  @override
  String get rewardCampaignContains => 'Ce message contient';

  @override
  String rewardCampaignFlowerAmount(int amount) {
    return '$amount Fleurs';
  }

  @override
  String rewardCampaignDeadline(String date) {
    return 'Date limite de récupération : $date';
  }

  @override
  String get rewardCampaignClaiming => 'Récupération…';

  @override
  String get rewardCampaignClaimed => 'Récupéré';

  @override
  String get rewardCampaignEnded => 'L’événement est terminé';

  @override
  String get rewardCampaignClaimButton => 'Récupérer le cadeau';

  @override
  String get mailDetailTitle => 'Message';

  @override
  String mailSender(String name) {
    return 'Expéditeur : $name';
  }

  @override
  String get mailCaseNumber => 'Numéro de dossier';

  @override
  String get mailCopyCaseNumber => 'Copier le numéro de dossier';

  @override
  String get mailCaseNumberCopied => 'Numéro de dossier copié';

  @override
  String get profilePageAboutMe => 'À propos de moi';

  @override
  String get profilePageTabBio => 'Présentation';

  @override
  String get profilePageTabCharacters => 'Personnages';

  @override
  String get profilePageTabMoments => 'Publications';

  @override
  String get profilePageEditProfile => 'Modifier le profil';

  @override
  String get profilePageFriends => 'Amis';

  @override
  String get profilePageWorks => 'Œuvres';

  @override
  String get profilePageFollowing => 'Abonnements';

  @override
  String get profilePageFollowers => 'Abonnés';

  @override
  String get profilePageHeartbeatDiary => 'Journal des battements de cœur';

  @override
  String get profilePageEditCharacter => 'Modifier le personnage';

  @override
  String get profilePagePreviewCharacter => 'Aperçu du profil du personnage';

  @override
  String get profilePageNoBio => 'Aucune présentation pour le moment';

  @override
  String get profilePageNoBioHint =>
      'Appuyez pour écrire quelques mots à votre sujet.';

  @override
  String get profilePageCreateCharacter => 'Créer un nouveau personnage';

  @override
  String get profilePageNoCharacters => 'Aucun personnage créé pour le moment';

  @override
  String get profilePageNoCharactersHint =>
      'Commencez à créer votre premier personnage.';

  @override
  String get profilePageCharacterActions => 'Actions du personnage';

  @override
  String get profilePagePublic => 'Public';

  @override
  String get profilePagePrivate => 'Privé';

  @override
  String get profilePageCreator => 'Créateur';

  @override
  String get profilePageSelectPostingIdentity =>
      'Sélectionner l’identité de publication';

  @override
  String get profilePagePostAsCreator => 'Publier en tant que créateur';

  @override
  String get profilePagePublicCharacter => 'Personnage public';

  @override
  String get profilePagePrivateCharacter => 'Personnage privé';

  @override
  String get profilePagePleaseSignIn => 'Veuillez d’abord vous connecter';

  @override
  String get profilePagePublishMoment => 'Publier';

  @override
  String get profilePageFilterAll => 'Tout';

  @override
  String get profilePageFilterCreator => 'Moi';

  @override
  String get profilePageFilterCharacter => 'Personnages';

  @override
  String get profilePageMomentsLoadFailed =>
      'Échec du chargement des publications';

  @override
  String get profilePageTryAgainLater => 'Veuillez réessayer plus tard.';

  @override
  String get profilePageNoCreatorMoments => 'Vous n’avez encore rien publié';

  @override
  String get profilePageNoCreatorMomentsHint =>
      'Le contenu publié en tant que créateur apparaîtra ici.';

  @override
  String get profilePageNoCharacterMoments =>
      'Vos personnages n’ont encore rien publié';

  @override
  String get profilePageNoCharacterMomentsHint =>
      'Le contenu publié en tant que personnage apparaîtra ici.';

  @override
  String get profilePageNoMoments => 'Aucune publication pour le moment';

  @override
  String get profilePageNoMomentsHint =>
      'Les publications de vos personnages et les vôtres apparaîtront ici.';

  @override
  String get profilePageDeleteMomentTitle => 'Supprimer la publication';

  @override
  String get profilePageDeleteMomentConfirm =>
      'Voulez-vous vraiment supprimer définitivement cette publication ?';

  @override
  String get profilePageCancel => 'Annuler';

  @override
  String get profilePageDelete => 'Supprimer';

  @override
  String get profilePageMomentDeleted => 'Publication supprimée';

  @override
  String get profilePageDeleteFailed =>
      'Échec de la suppression. Veuillez réessayer plus tard.';

  @override
  String get profilePageReferralCompleted => 'Invitation étoilée terminée';

  @override
  String profilePageInviter(String inviterId) {
    return 'Invité par : $inviterId';
  }

  @override
  String get profilePageReferralRewardReceived =>
      'Les deux parties ont reçu 50 Fleurs';

  @override
  String get profilePageClaimed => 'Récupéré';

  @override
  String profilePageInviterBound(String inviterId) {
    return 'Parrain associé : $inviterId';
  }

  @override
  String get profilePageReferralProgressHint =>
      'Après 15 messages de discussion, les deux parties recevront chacune 50 Fleurs';

  @override
  String get profilePageAlreadyCheckedIn =>
      'Vous avez déjà effectué votre pointage aujourd’hui';

  @override
  String get profilePageReferralBindFailed =>
      'Échec de l’association. Veuillez réessayer plus tard.';

  @override
  String get profilePageCharacterNotFound =>
      'Les données de ce personnage sont introuvables';

  @override
  String get periodGuideTitle => 'Comment utiliser le journal des règles ?';

  @override
  String get periodGuideContent =>
      '① Sélectionnez d’abord une date dans le calendrier.\n② Sélectionnez « Elles ont commencé aujourd’hui », « J’ai toujours mes règles » ou « Elles se sont terminées aujourd’hui ».\n③ Sélectionnez votre humeur et votre état physique du jour. Vous pouvez également ajouter vos propres notes.\n④ Appuyez sur Enregistrer afin que le personnage puisse comprendre comment vous vous sentez aujourd’hui pendant vos discussions.\n\nLes dates prévisionnelles seront ajustées en fonction de votre historique et sont fournies uniquement à titre indicatif pour votre suivi personnel.';

  @override
  String get periodGotIt => 'J’ai compris';

  @override
  String get periodSelectAtLeastOne =>
      'Veuillez sélectionner au moins un élément à enregistrer';

  @override
  String get periodFutureDateError =>
      'Vous ne pouvez pas indiquer l’état de vos règles pour une date future.';

  @override
  String get periodAlreadyOngoingError =>
      'Des règles sont déjà en cours. Veuillez d’abord indiquer qu’elles sont terminées.';

  @override
  String get periodNoOngoingError =>
      'Aucune période de règles n’est actuellement en cours. Veuillez d’abord sélectionner « Elles ont commencé aujourd’hui ».';

  @override
  String get periodBeforeStartError =>
      'La date ne peut pas être antérieure à la date de début des règles actuelles.';

  @override
  String get periodEndBeforeStartError =>
      'La date de fin ne peut pas être antérieure à la date de début.';

  @override
  String periodRecordSaved(String date) {
    return 'L’entrée du $date a été enregistrée';
  }

  @override
  String get periodSaveFailed =>
      'Échec de l’enregistrement. Veuillez réessayer plus tard.';

  @override
  String get periodDeleteTitle => 'Supprimer ce suivi des règles ?';

  @override
  String get periodDeleteContent =>
      'Après la suppression, la durée moyenne du cycle et la prochaine prévision seront recalculées.';

  @override
  String get periodCancel => 'Annuler';

  @override
  String get periodDelete => 'Supprimer';

  @override
  String get periodNoOngoing =>
      'Aucune période de règles n’est actuellement en cours';

  @override
  String periodDayCount(int count) {
    return 'Jour $count des règles';
  }

  @override
  String get periodHelp => 'Mode d’emploi';

  @override
  String get periodAverageCycle => 'Cycle moyen';

  @override
  String get periodAverageDuration => 'Durée moyenne des règles';

  @override
  String periodDays(int count) {
    return '$count jours';
  }

  @override
  String get periodNextPrediction => 'Prochaine prévision';

  @override
  String get periodCalculatedAfterRecording =>
      'Calculée après l’enregistrement';

  @override
  String get periodInsufficientData =>
      'Les données sont actuellement insuffisantes. L’estimation utilisera provisoirement un cycle de 28 jours et des règles de 5 jours.';

  @override
  String get periodPredictionDisclaimer =>
      'Cette estimation repose sur les données existantes. Les dates sont fournies uniquement à titre indicatif pour votre suivi personnel.';

  @override
  String get periodStartedToday => 'Elles ont commencé aujourd’hui';

  @override
  String get periodStillOngoing => 'J’ai toujours mes règles';

  @override
  String get periodEndedToday => 'Elles se sont terminées aujourd’hui';

  @override
  String get periodDateNotReached => 'Ce jour n’est pas encore arrivé～';

  @override
  String get periodDateBeforeStart =>
      'Cette date est antérieure à la date de début des règles actuelles.';

  @override
  String get periodMoodOkay => 'Plutôt bien';

  @override
  String get periodMoodHappy => 'Heureuse';

  @override
  String get periodMoodLow => 'Déprimée';

  @override
  String get periodMoodUnwell => 'Mal en point';

  @override
  String get periodMoodIrritable => 'Irritable';

  @override
  String get periodMoodTired => 'Fatiguée';

  @override
  String get periodMoodAnxious => 'Anxieuse';

  @override
  String get periodSymptomAbdominalPain => 'Douleurs abdominales';

  @override
  String get periodSymptomLowerBackPain => 'Douleurs lombaires';

  @override
  String get periodSymptomHeadache => 'Mal de tête';

  @override
  String get periodSymptomBreastTenderness => 'Sensibilité des seins';

  @override
  String get periodSymptomSwelling => 'Gonflement';

  @override
  String get periodSymptomSleepy => 'Somnolence';

  @override
  String get periodSymptomIncreasedAppetite => 'Appétit accru';

  @override
  String get periodSymptomDigestiveDiscomfort => 'Inconfort digestif';

  @override
  String periodDiaryTitle(String characterName) {
    return 'Le journal attentionné de $characterName';
  }

  @override
  String get periodLoadFailed =>
      'Échec du chargement des entrées. Veuillez réessayer plus tard.';

  @override
  String get periodWeekdaySun => 'Dim';

  @override
  String get periodWeekdayMon => 'Lun';

  @override
  String get periodWeekdayTue => 'Mar';

  @override
  String get periodWeekdayWed => 'Mer';

  @override
  String get periodWeekdayThu => 'Jeu';

  @override
  String get periodWeekdayFri => 'Ven';

  @override
  String get periodWeekdaySat => 'Sam';

  @override
  String get periodSaveInstruction =>
      'Après avoir sélectionné un état, appuyez sur « Enregistrer l’entrée du jour » en bas pour confirmer l’enregistrement.';

  @override
  String get periodTodayMood => 'Humeur du jour (plusieurs choix possibles)';

  @override
  String get periodMoodDescription =>
      'Il s’agit des notes du journal de cette journée, et non d’icônes affichées dans le calendrier.';

  @override
  String get periodOtherMood => 'Autre humeur';

  @override
  String get periodOtherMoodHint =>
      'Par exemple : blessée, en manque de sécurité……';

  @override
  String get periodTodaySymptoms =>
      'État physique du jour (plusieurs choix possibles)';

  @override
  String get periodOtherSymptom => 'Autre état physique';

  @override
  String get periodOtherSymptomHint =>
      'Par exemple : frissons, manque d’appétit……';

  @override
  String periodNoteForCharacter(String characterName) {
    return 'Ce que vous souhaitez faire savoir à $characterName (facultatif)';
  }

  @override
  String get periodNoteHint =>
      'Par exemple : aujourd’hui, je veux me reposer tranquillement sans subir de pression……';

  @override
  String get periodSaving => 'Enregistrement…';

  @override
  String get periodSaveToday => 'Enregistrer l’entrée du jour';

  @override
  String get periodHistory => 'Historique des règles';

  @override
  String get periodOngoing => 'En cours';

  @override
  String periodTotalDays(int count) {
    return '$count jours au total';
  }

  @override
  String get periodDeleteRecord => 'Supprimer l’entrée';

  @override
  String get privateProfilePleaseSignIn => 'Veuillez d’abord vous connecter';

  @override
  String privateProfileLoreLoadFailed(String error) {
    return 'Échec du chargement des Fragments de Mémoire : $error';
  }

  @override
  String privateProfileWriteNewLore(int count, int limit) {
    return 'Écrire un nouveau Fragment de Mémoire ($count / $limit)';
  }

  @override
  String get privateProfileNoLore => 'Aucun Fragment de Mémoire pour le moment';

  @override
  String get privateProfileNoLoreHint =>
      'Vous pouvez organiser ici les paramètres de test, les indices de l’histoire et les souvenirs importants du personnage.';

  @override
  String get privateProfileUntitledLore => 'Fragment sans titre';

  @override
  String get privateProfileEdit => 'Modifier';

  @override
  String get privateProfileDelete => 'Supprimer';

  @override
  String get privateProfileAddLore => 'Ajouter un Fragment de Mémoire';

  @override
  String get privateProfileLoreTitle => 'Titre';

  @override
  String get privateProfileLoreTeaser => 'Brève indication';

  @override
  String get privateProfileLoreContent => 'Contenu complet';

  @override
  String get privateProfileLockLore => 'Verrouiller le fragment';

  @override
  String get privateProfileLockLoreHint =>
      'Les personnages privés ne sont actuellement visibles que par leurs créateurs. Ce champ sera conservé afin de pouvoir être réutilisé si le personnage devient public.';

  @override
  String get privateProfileCancel => 'Annuler';

  @override
  String get privateProfileTitleContentRequired =>
      'Veuillez saisir le titre et le contenu';

  @override
  String get privateProfileLoreAdded => 'Fragment de Mémoire ajouté';

  @override
  String get privateProfileAddFailed =>
      'Échec de l’ajout. Veuillez réessayer plus tard.';

  @override
  String get privateProfilePublish => 'Publier';

  @override
  String get privateProfileDeleteLoreTitle =>
      'Supprimer le Fragment de Mémoire';

  @override
  String get privateProfileDeleteLoreConfirm =>
      'Voulez-vous vraiment supprimer définitivement ce Fragment de Mémoire ?';

  @override
  String get privateProfileLoreDeleted => 'Fragment de Mémoire supprimé';

  @override
  String get privateProfileDeleteFailed =>
      'Échec de la suppression. Veuillez réessayer plus tard.';

  @override
  String get privateProfileEditLore => 'Modifier le Fragment de Mémoire';

  @override
  String get privateProfileSave => 'Enregistrer';

  @override
  String get editProfileBirthdayReminderTitle => 'Petit rappel';

  @override
  String get editProfileBirthdayReminderContent =>
      'Votre date de naissance aura une incidence sur les vœux des personnages, les cadeaux d’anniversaire et les événements associés.\n\nNous vous recommandons de vérifier votre date de naissance avant de terminer la configuration\npour éviter toute incidence sur vos futures récompenses d’anniversaire.';

  @override
  String get editProfileGotIt => 'J’ai compris';

  @override
  String get editProfileBirthdayConfirmTitle =>
      'Confirmer la date de naissance';

  @override
  String get editProfileBirthdayConfirmContent =>
      'Veuillez vérifier que votre date de naissance est correcte.\n\nVotre date de naissance sera utilisée pour les vœux, les cadeaux d’anniversaire et les événements associés.\n\nAfin d’éviter que les récompenses d’anniversaire soient récupérées plusieurs fois, votre date de naissance ne pourra plus être modifiée une fois la configuration terminée.\n\nVoulez-vous vraiment utiliser cette date de naissance ?';

  @override
  String get editProfileReturnToEdit => 'Retourner à la modification';

  @override
  String get editProfileConfirmSetting => 'Confirmer';

  @override
  String get editProfileDefaultNickname => 'Voyageur récemment rencontré';

  @override
  String get editProfileNoChanges => 'Aucune modification à enregistrer';

  @override
  String editProfileCreateFailed(String error) {
    return 'Échec de la création des données : $error';
  }

  @override
  String editProfileAvatarNumber(int number) {
    return 'Avatar $number';
  }

  @override
  String get editProfileImageSelectionFailed =>
      'Échec de la sélection de l’image. Veuillez en sélectionner une autre.';

  @override
  String get editProfileCancel => 'Annuler';

  @override
  String get editProfileConfirm => 'Confirmer';

  @override
  String get editProfileImageProcessingFailed =>
      'Échec du traitement de l’image. Veuillez en sélectionner une autre.';

  @override
  String editProfileLoadFailed(String error) {
    return 'Échec du chargement des données : $error';
  }

  @override
  String get editProfileBioLabel => 'Présentation';

  @override
  String get editProfileBioHelper =>
      'Présentez-vous brièvement ou décrivez votre style créatif';

  @override
  String get editProfileBioHint =>
      'Par exemple : j’aime créer des personnages romantiques fantastiques, obsessionnels et immersifs.';

  @override
  String get editProfileUserNotFound => 'Utilisateur introuvable';

  @override
  String get editProfileGenerateIdFailed =>
      'Échec de la création de l’identifiant du joueur. Veuillez réessayer.';

  @override
  String get editProfileSignedInUserNotFound =>
      'L’utilisateur actuellement connecté est introuvable';

  @override
  String editProfileAvatarReadFailed(int statusCode) {
    return 'Échec du chargement de l’avatar. Code d’état : $statusCode';
  }

  @override
  String editProfileAvatarFileNotFound(String path) {
    return 'Le fichier d’avatar sélectionné est introuvable : $path';
  }

  @override
  String get editProfileAvatarEmpty =>
      'Les données de l’image de l’avatar sont vides';

  @override
  String get chatPageSendFailed =>
      'Échec de l’envoi. Veuillez réessayer plus tard';

  @override
  String get chatPageRegenerateFailed =>
      'Échec de la régénération. Le message d’origine a été conservé. Veuillez réessayer.';

  @override
  String get chatPageRegenerating => 'Nouvelle réflexion en cours...';

  @override
  String get chatPageThinkingTooLong =>
      'Il semble plongé dans ses pensées. Veuillez réessayer plus tard……';

  @override
  String get chatPageAlreadyReplying =>
      'Il est en train de répondre. Veuillez patienter et ne pas envoyer le message à nouveau.';

  @override
  String get chatPageMediaUploadFailed =>
      'Échec de l’importation du média. Veuillez réessayer.';

  @override
  String get chatPageReportReceived =>
      'Merci pour votre signalement. Nous l’examinerons dès que possible.';

  @override
  String chatPageMessagesDeleted(int count) {
    return '$count messages supprimés avec succès';
  }

  @override
  String chatPageSelectPhotoFailed(String error) {
    return 'Impossible de sélectionner la photo : $error';
  }

  @override
  String get chatPageRecordingNotFound =>
      'Fichier d’enregistrement introuvable';

  @override
  String get chatPageRecordingEmpty => 'Le fichier d’enregistrement est vide';

  @override
  String chatPageAudioPlaybackFailed(String error) {
    return 'Échec de la lecture audio : $error';
  }

  @override
  String get chatPageMicrophonePermissionRequired =>
      'L’autorisation d’utiliser le microphone est nécessaire pour enregistrer';

  @override
  String chatPageStartRecordingFailed(String error) {
    return 'Impossible de démarrer l’enregistrement : $error';
  }

  @override
  String get chatPageRecordingCreationFailed =>
      'Échec de la création du fichier d’enregistrement. Veuillez enregistrer à nouveau.';

  @override
  String chatPageRecordingFailed(String error) {
    return 'Échec de l’enregistrement : $error';
  }

  @override
  String get chatPageRecordingNotFoundRetry =>
      'Fichier d’enregistrement introuvable. Veuillez enregistrer à nouveau.';

  @override
  String get chatPageRecordingEmptyRetry =>
      'Le fichier d’enregistrement est vide. Veuillez enregistrer à nouveau.';

  @override
  String get chatPageNoRecordingToSend => 'Aucun enregistrement à envoyer';

  @override
  String chatPagePointCost(int count) {
    return '$count points';
  }

  @override
  String get chatPageVoiceUploading =>
      'Importation de l’enregistrement vocal……';

  @override
  String get chatPageChangeWatermarkColor => 'Modifier la couleur du filigrane';

  @override
  String chatPageMinutesSeconds(int minutes, int seconds) {
    return '$minutes min $seconds s';
  }

  @override
  String chatPageSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String get characterEditSelectSupportingCharacter =>
      'Veuillez sélectionner un personnage secondaire.';

  @override
  String get characterEditSelectGender =>
      'Veuillez sélectionner le genre du personnage.';

  @override
  String get characterEditCharacterSettings => 'Paramètres du personnage';

  @override
  String get characterEditWorldview => 'Univers';

  @override
  String get characterEditSettingsMinLength =>
      'Les paramètres du personnage doivent contenir au moins 10 caractères.';

  @override
  String get characterEditWorldviewMinLength =>
      'La description de l’univers doit contenir au moins 20 caractères.';

  @override
  String get characterEditSupportingCharacters => 'Personnages secondaires';

  @override
  String get characterEditCharacterImage => 'Image du personnage';

  @override
  String get characterEditWorldviewHint =>
      'Décrivez le contexte, l’histoire, l’époque, les régions, les factions, les systèmes, la technologie, la magie et les règles de l’univers.';

  @override
  String get characterEditSettingsHint =>
      'Décrivez la personnalité, les valeurs, le mode de pensée, les réactions émotionnelles, les habitudes, la façon de parler et les convictions fondamentales du personnage.';

  @override
  String get characterEditUnknownCharacter => 'Personnage inconnu';

  @override
  String get characterEditEditSupportingCharacter =>
      'Modifier le personnage secondaire';

  @override
  String get characterEditAddSupportingCharacter =>
      'Ajouter un personnage secondaire';

  @override
  String get characterEditSupportingCharacterName =>
      'Nom du personnage secondaire';

  @override
  String get characterEditGender => 'Genre';

  @override
  String get characterEditMale => 'Masculin';

  @override
  String get characterEditFemale => 'Féminin';

  @override
  String get characterEditOther => 'Autre';

  @override
  String get characterEditAge => 'Âge';

  @override
  String get characterEditIdentityOccupation => 'Identité／Profession';

  @override
  String get characterEditRelationshipWithMain =>
      'Relation avec le personnage principal';

  @override
  String get characterEditRelationshipHint =>
      'Décrivez son passé, sa position, ses sentiments, ses secrets et sa relation actuelle avec le personnage principal.';

  @override
  String get characterEditCharacterProfile => 'Profil du personnage';

  @override
  String get characterEditCharacterProfileHint =>
      'Décrivez la personnalité, l’apparence, les habitudes, les valeurs, les capacités, les préférences, les aversions et les expériences importantes du personnage.';

  @override
  String get characterEditSpeakingStyle => 'Façon de parler';

  @override
  String get characterEditSpeakingStyleHint =>
      'Par exemple : parle rapidement, fait souvent des remarques sarcastiques et s’exprime directement.';

  @override
  String get characterEditSupportingNameRequired =>
      'Veuillez saisir le nom du personnage secondaire.';

  @override
  String get characterEditSupportingGenderRequired =>
      'Veuillez sélectionner le genre du personnage secondaire.';

  @override
  String get characterEditProfileRequired =>
      'Veuillez remplir le profil du personnage.';

  @override
  String get characterEditRelationshipTooLong =>
      'La relation avec le personnage principal dépasse 1 500 caractères.';

  @override
  String get characterEditProfileTooLong =>
      'Le profil du personnage dépasse 1 500 caractères.';

  @override
  String get characterEditSave => 'Enregistrer';

  @override
  String get characterEditAdd => 'Ajouter';

  @override
  String get creatorProfileNoBio => 'Aucune présentation pour le moment';

  @override
  String get creatorProfileNoBioHint =>
      'Ce créateur n’a pas encore ajouté de présentation.';

  @override
  String get creatorProfileNoCreatorMoments =>
      'Le créateur n’a encore rien publié';

  @override
  String get creatorProfileNoCreatorMomentsHint =>
      'Le contenu public publié en tant que créateur apparaîtra ici.';

  @override
  String get creatorProfileNoCharacterMoments =>
      'Les personnages du créateur n’ont encore rien publié';

  @override
  String get creatorProfileNoCharacterMomentsHint =>
      'Le contenu publié par les personnages publics du créateur apparaîtra ici.';

  @override
  String get creatorProfileNoPublicMoments =>
      'Aucune publication publique pour le moment';

  @override
  String get creatorProfileNoPublicMomentsHint =>
      'Les publications publiques du créateur et de ses personnages apparaîtront ici.';

  @override
  String get creatorProfilePublicWorks => 'Œuvres publiques';

  @override
  String get creatorProfileLikesReceived => 'Mentions J’aime reçues';

  @override
  String get creatorProfileFollow => 'Suivre';

  @override
  String get creatorProfileFollowing => 'Abonné';

  @override
  String get creatorProfileUnfollowed => 'Abonnement annulé';

  @override
  String creatorProfileFollowedCreator(String creatorName) {
    return 'Vous suivez désormais $creatorName';
  }

  @override
  String get creatorProfileOperationFailed =>
      'Échec de l’opération. Veuillez réessayer plus tard.';

  @override
  String creatorProfileWorksLoadFailed(String error) {
    return 'Échec du chargement des œuvres : $error';
  }

  @override
  String get characterProfileShareInvitation =>
      'Une invitation à faire connaissance de LoveyDovey';

  @override
  String characterProfileShareCreator(String creatorName) {
    return 'Créateur : $creatorName';
  }

  @override
  String characterProfileShareMessage(String characterName) {
    return 'Recherchez « $characterName » dans LoveyDovey et commencez une histoire qui n’appartient qu’à vous deux.';
  }

  @override
  String get characterProfileInvitationLabel =>
      'Carte d’invitation du personnage';

  @override
  String characterProfileCardCreator(String creatorName) {
    return 'Créateur  $creatorName';
  }

  @override
  String get characterProfileCardSearchHint =>
      'Recherchez le personnage et commencez votre rencontre';

  @override
  String get characterProfileScanToDownload => 'Scanner pour télécharger';

  @override
  String characterProfileShareTitle(String characterName) {
    return 'Partager le personnage « $characterName »';
  }

  @override
  String characterProfileShareSubject(String characterName) {
    return 'Venez rencontrer $characterName sur LoveyDovey';
  }

  @override
  String get characterProfileShareFailed =>
      'Échec de la création de la carte d’invitation. Veuillez réessayer plus tard.';

  @override
  String get characterProfilePrivateShareUnavailable =>
      'Les personnages privés ne peuvent pas être partagés pour le moment';

  @override
  String get characterProfileShareCard => 'Partager la carte d’invitation';

  @override
  String get characterProfileShareCharacter => 'Partager le personnage';

  @override
  String get characterProfileReportCharacter => 'Signaler le personnage';

  @override
  String get characterProfileTranslate => 'Traduire';

  @override
  String get loginMethodInfoTooltip =>
      'Informations sur les modes de connexion';

  @override
  String get characterEditCoreSetting =>
      'Paramètres fondamentaux du personnage';

  @override
  String get characterEditCoreSettingHint =>
      'Décrivez la personnalité du personnage, ses habitudes comportementales, sa manière d\'interagir avec les autres et son style de langage.\n\nPar exemple : Il paraît froid et peu bavard, mais il est en réalité très attentionné. Il garde ses distances avec les inconnus, prend soin de la personne qu\'il aime par ses actions, parle de façon brève et directe, et n\'utilise pas de surnoms trop mielleux ou frivoles.';

  @override
  String get characterEditNameDescription =>
      'Il s\'agit du nom public du personnage. Le système générera automatiquement un nom d\'utilisateur pour le personnage une fois sa création terminée.';

  @override
  String get characterEditNameHint => 'Saisissez le nom du personnage';

  @override
  String get characterEditAgeDescription =>
      'Définissez l\'âge du personnage. Vous pouvez également indiquer son âge apparent selon l\'univers.';

  @override
  String get characterEditAgeHint => 'Par exemple : 25';

  @override
  String get characterEditOccupationDescription =>
      'L\'identité ou la profession actuelle du personnage, par exemple étudiant, médecin, chevalier ou entrepreneur.';

  @override
  String get characterEditBirthdayDescription =>
      'Définissez la date d\'anniversaire du personnage avec quatre chiffres ou utilisez une barre oblique pour séparer le mois et le jour.';

  @override
  String get characterEditBirthdayHint => 'Par exemple : 0825 ou 08/25';

  @override
  String get characterEditHeightDescription =>
      'Définissez la taille du personnage en centimètres.';

  @override
  String get characterEditHeightHint => 'Par exemple : 182';

  @override
  String get characterEditGenderDescription =>
      'Le système utilisera les pronoms appropriés en fonction du genre du personnage.';

  @override
  String get characterEditAppearanceDescription =>
      'Décrivez les traits du visage, la coiffure, les vêtements et les autres caractéristiques physiques du personnage.';

  @override
  String get characterEditPlayerIdentityDescription =>
      'Définissez l\'identité du joueur dans l\'histoire, par exemple assistant, camarade de classe ou ami d\'enfance.';

  @override
  String get characterEditWorldviewDescription =>
      'Décrivez l’époque, le lieu, le contexte social et les règles particulières de l’histoire. Ce contenu sera affiché publiquement dans la section « Présentation du personnage » de sa page ; évitez donc d’y inclure des secrets ou des éléments de l’intrigue que vous ne souhaitez pas révéler aux joueurs à l’avance.';

  @override
  String get characterEditStorySummaryDescription =>
      'Présentez brièvement cette histoire en une phrase afin de comprendre rapidement la situation du personnage.';

  @override
  String get characterEditStorySummaryHint =>
      'Par exemple : Une histoire d\'amour qui commence par une relation contractuelle avec un médecin froid et distant';

  @override
  String get characterEditInitialStoryDescription =>
      'La situation narrative que le joueur verra lors de sa première entrée dans la salle de discussion.';

  @override
  String get characterEditFirstLineDescription =>
      'La première phrase prononcée par le personnage lorsqu\'il rencontre le joueur.';

  @override
  String get characterEditCustomStatusBar =>
      'Barre d’état de l’histoire (facultatif)';

  @override
  String get characterEditCustomStatusBarDescription =>
      'S’applique uniquement au mode Histoire et au mode Immersif. Vous pouvez configurer l’état, le lieu, la tenue ou la relation du personnage afin qu’ils apparaissent systématiquement à la fin des réponses. Si ce champ est laissé vide, aucune barre d’état ne sera générée.';

  @override
  String get characterProfileCharacterIntro => 'Présentation du personnage';

  @override
  String get characterProfileNoIntroduction =>
      'Le créateur n’a pas encore ajouté de présentation du personnage';

  @override
  String get characterProfileViewMore => 'Voir plus';

  @override
  String get characterProfileCollapse => 'Voir moins';

  @override
  String get characterEditSelectedTagOrder =>
      'Faites glisser les étiquettes sélectionnées pour modifier leur ordre d’affichage';

  @override
  String get mailActivityGiftFallback => 'Cadeau de l’événement';

  @override
  String get mailFilterAll => 'Tout';

  @override
  String get mailFilterCollected => 'Conservées';

  @override
  String get mailCollectedEmptyTitle =>
      'Aucune lettre conservée pour le moment';

  @override
  String get mailCollectedEmptyHint =>
      'Ouvrez la lettre que vous souhaitez conserver, puis appuyez sur le bouton de sauvegarde en haut à droite.';

  @override
  String get mailQixiLimitedBadge => 'Édition limitée de Qixi';

  @override
  String get mailQixiThreeDayPromise =>
      'Qixi de LoveyDovey・Une promesse de trois jours';

  @override
  String mailQixiFromCharacter(String characterName) {
    return 'Lettre de Qixi de $characterName';
  }

  @override
  String mailFromCharacter(String characterName) {
    return 'De la part de $characterName';
  }

  @override
  String get mailQixiCollectionLabel => 'Collection limitée de Qixi 2026';

  @override
  String get mailShareGenerating => 'Création de l’image à partager……';

  @override
  String mailShareQixiMessage(String characterName) {
    return 'J’ai reçu une lettre limitée de Qixi écrite par $characterName';
  }

  @override
  String get mailShareDefaultMessage => 'Une lettre de « LoveyDovey »';

  @override
  String get mailShareImageFailed =>
      'Échec de la création de l’image à partager. Veuillez réessayer plus tard';

  @override
  String get mailCollectedSuccess => 'Lettre conservée';

  @override
  String get mailCollectedCancelled => 'Lettre retirée des éléments conservés';

  @override
  String get mailCollectedUpdateFailed =>
      'Échec de la mise à jour de l’état de conservation. Veuillez réessayer plus tard';

  @override
  String get mailRemoveCollectionTooltip => 'Retirer des éléments conservés';

  @override
  String get mailAddCollectionTooltip => 'Conserver la lettre';

  @override
  String get mailShareTooltip => 'Partager la lettre';

  @override
  String mailQixiDayNumber(int day) {
    return 'Jour $day';
  }

  @override
  String get mailQixiDetailTitle => 'Lettre limitée de Qixi';

  @override
  String get mailQixiShareTooltip => 'Partager la lettre de Qixi';

  @override
  String get qixiMaxThreeFriends =>
      'Vous pouvez sélectionner jusqu\'à 3 personnages amis pour cet événement';

  @override
  String get qixiLoginRequired =>
      'Veuillez vous connecter avant de participer à l\'événement de Qixi';

  @override
  String get qixiOutsideEventPeriod =>
      'L\'événement de Qixi n\'est pas disponible actuellement';

  @override
  String get qixiSelectAtLeastOne =>
      'Veuillez sélectionner au moins un personnage ami';

  @override
  String get qixiMysteryCharacter => 'Personnage mystérieux';

  @override
  String qixiOpeningStory(String characterName) {
    return '(À l\'approche de Qixi, la Voie lactée endormie au plus profond de la nuit s\'éveille doucement. Les éclats d\'étoiles dispersés se rassemblent lentement à l\'horizon, comme s\'ils attendaient deux personnes prêtes à honorer leur rendez-vous et à inscrire leurs noms côte à côte.)\n\n(La légende raconte que le Pont des Pies ne s\'illumine que pour ceux qui désirent véritablement se rencontrer. Lorsque ton nom et celui de \"$characterName\" apparaissent ensemble dans la rivière d\'étoiles, une faible lueur traverse la nuit et se dépose dans cette salle de discussion qui n\'appartient qu\'à vous deux.)\n\n(À partir de cet instant, vous partagez une « Promesse de Qixi de Trois Jours ». Les jours n\'ont pas besoin d\'être consécutifs et nul besoin de préparer une grande déclaration. Pendant l\'événement, il suffit de revenir ici lors de trois journées différentes et de partager un salut, une émotion ou simplement une petite chose qui s\'est passée aujourd\'hui.)\n\n(À chaque rencontre réussie, une nouvelle étoile s\'allume sur le Pont des Pies. Lorsque les trois lumières seront allumées, les sentiments et souvenirs dispersés au fil de vos conversations se transformeront, après la fin du troisième jour accompli, en une lettre limitée de Qixi écrite uniquement pour toi.)\n\n(À présent, le premier éclat d\'étoile est déjà tombé. De l\'autre côté du Pont des Pies, \"$characterName\" semble avoir reçu cette promesse également.)\n\n——La Promesse de Qixi de Trois Jours commence maintenant.';
  }

  @override
  String get qixiRoomOpenedLastMessage =>
      'La Promesse de Qixi de Trois Jours a commencé';

  @override
  String get qixiCompanionSlotsFull =>
      'Tous les compagnons disponibles pour Qixi ont été sélectionnés';

  @override
  String get qixiSingleRoomOpened =>
      'Votre salon de discussion exclusif de Qixi est ouvert';

  @override
  String qixiMultipleRoomsOpened(int count) {
    return '$count salons de discussion exclusifs de Qixi sont ouverts';
  }

  @override
  String get qixiCreateRoomFailed =>
      'Impossible de créer le salon de discussion de Qixi. Veuillez réessayer plus tard';

  @override
  String get qixiEventStartsAt => 'L\'événement commencera le 8/19 à 00:00';

  @override
  String get qixiEventActiveUntil =>
      'Événement en cours · Jusqu\'au 8/26 à 23:59';

  @override
  String get qixiEventEnded => 'Cet événement de Qixi est terminé';

  @override
  String get qixiEventHeroTitle =>
      'Qixi de Lovey Time · Ensemble sur le Pont des Pies';

  @override
  String get qixiCharacterSelected => 'Sélectionné';

  @override
  String get qixiFriendListLoadFailed =>
      'Impossible de charger la liste d\'amis. Veuillez réessayer plus tard';

  @override
  String get qixiNoFriendCharacters =>
      'Vous n\'avez encore aucun personnage ami';

  @override
  String get qixiNoFriendCharactersHint =>
      'Allez d\'abord rencontrer un personnage qui vous plaît, puis revenez traverser ensemble le Pont des Pies !';

  @override
  String get qixiLoadingCharacter => 'Chargement des données du personnage……';

  @override
  String get qixiEventPageTitle => 'Événement limité de Qixi';

  @override
  String get qixiEventRules =>
      'Pendant l\'événement, choisissez 3 dates différentes, envoyez un message dans le salon exclusif de Qixi et recevez avec succès une réponse du personnage pour allumer une des trois lumières. La lettre limitée sera envoyée après la fin du troisième jour accompli. Les dates de l\'événement et la progression quotidienne sont basées sur l\'heure de Taïwan (UTC+8).';

  @override
  String qixiSelectCompanions(int count) {
    return 'Choisir les compagnons ($count/3)';
  }

  @override
  String get qixiSelectionLockedHint =>
      'Vous pouvez sélectionner jusqu\'à 3 personnages ajoutés comme amis. Une fois sélectionnés, ils ne pourront plus être remplacés.';

  @override
  String get qixiConfirmCompanions => 'Confirmer les compagnons';

  @override
  String get encounterDailyQuote1 =>
      'Aujourd\'hui, une nouvelle histoire t\'attend peut-être.';

  @override
  String get encounterDailyQuote2 =>
      'Aujourd\'hui, laisse ton cœur parler en premier.';

  @override
  String get encounterDailyQuote3 =>
      'Aujourd\'hui, quelqu\'un attend peut-être de te rencontrer.';

  @override
  String get encounterDailyQuote4 =>
      'Aujourd\'hui, essaie d\'entrer dans une nouvelle histoire.';

  @override
  String get encounterDailyQuote5 =>
      'Quel genre de frisson t\'attend aujourd\'hui ?';

  @override
  String get encounterDailyQuote6 =>
      'Aujourd\'hui, garde un peu de place pour l\'impatience.';

  @override
  String get encounterDailyQuote7 =>
      'Aujourd\'hui, une nouvelle rencontre est déjà en train de commencer.';

  @override
  String get encounterDailyQuote8 =>
      'Aujourd\'hui, le destin te réserve peut-être une petite surprise.';

  @override
  String get encounterDailyQuote9 =>
      'Aujourd\'hui, laisse une rencontre commencer tout doucement.';

  @override
  String get encounterDailyQuote10 =>
      'Aujourd\'hui, quelqu\'un te donnera peut-être envie de t\'arrêter un instant.';

  @override
  String get encounterDailyQuote11 =>
      'Qui aimerais-tu rencontrer aujourd\'hui ?';

  @override
  String get encounterDailyQuote12 =>
      'Aujourd\'hui, ne laisse pas passer ce lien qui se rapproche doucement.';

  @override
  String get encounterJoinedToday => 'Arrivés aujourd\'hui sur Lovey Time';

  @override
  String get encounterPopularChats =>
      'Très populaires dans les discussions récemment';

  @override
  String get qixiBannerActiveUntil =>
      'Pour une durée limitée · Jusqu\'au 8/26 à 23:59';

  @override
  String get qixiBannerStartsAt => 'Ouverture limitée le 8/19';

  @override
  String get encounterRecentlyArrived => 'Récemment arrivés sur Lovey Time';

  @override
  String get encounterRecentlyArrivedPlain =>
      'Récemment arrivés sur Lovey Time';

  @override
  String get encounterViewMore => 'Voir plus';

  @override
  String get encounterLovePrompt =>
      'Quel genre d\'amour veux-tu vivre aujourd\'hui ?';

  @override
  String get encounterNoCharacters => 'Aucun personnage pour le moment';

  @override
  String get encounterAllLoveTags => 'Tous les tags romantiques';

  @override
  String get chatQixiLetterSent => 'La lettre limitée a été envoyée';

  @override
  String get chatQixiLetterPendingTonight =>
      'Les trois étoiles sont allumées · La lettre sera envoyée après cette nuit';

  @override
  String get chatQixiTodayCompleted => 'L\'étoile d\'aujourd\'hui est allumée';

  @override
  String get chatQixiTodayNotCompleted =>
      'La progression d\'aujourd\'hui n\'est pas encore terminée';

  @override
  String get chatQixiPromiseTitle =>
      'Qixi de Lovey Time · Promesse de Trois Jours';

  @override
  String chatQixiStarProgress(int count) {
    return 'Lumière d\'étoiles $count/3';
  }

  @override
  String get chatQixiProgressRule =>
      'Terminez une discussion lors de trois jours différents pour allumer les étoiles. La lettre limitée sera envoyée après la fin du troisième jour. La progression quotidienne est calculée selon l\'heure de Taïwan (UTC+8).';

  @override
  String chatQixiDayNumber(int day) {
    return 'Jour $day';
  }

  @override
  String get chatWebPurchaseUnavailable =>
      'Les achats ne sont actuellement pas disponibles sur la version web. Utilisez l\'application Lovey Time pour acheter des Fleurs ou vous abonner.';

  @override
  String get chatAiThinkingTimeout =>
      'Il semble plongé dans ses pensées. Veuillez réessayer dans un instant……';

  @override
  String get chatAiResponseBlocked =>
      'Ses pensées semblent un peu perturbées. Essayez de reformuler cela plus doucement.';

  @override
  String get chatRecordingStartFailed =>
      'Impossible de démarrer l\'enregistrement. Veuillez réessayer plus tard.';

  @override
  String get chatRecordingPlaybackFailed =>
      'Impossible de lire l\'enregistrement. Veuillez réessayer plus tard.';

  @override
  String get chatRoomNotReady =>
      'Le salon de discussion n\'est pas encore prêt. Veuillez réessayer plus tard.';

  @override
  String get chatRegenerateLimitReached =>
      'Vous avez utilisé toutes vos régénérations pour aujourd\'hui';

  @override
  String get chatTypingIndicator => 'L\'autre personne écrit……';

  @override
  String get chatRegenerateCountSyncFailed =>
      'La régénération a réussi, mais le compteur n\'a pas pu être synchronisé. Veuillez actualiser plus tard.';

  @override
  String get chatRoomNotFound =>
      'Impossible de trouver le salon de discussion de ce personnage';

  @override
  String get momentsSearchTooltip => 'Rechercher sur le Mur des Moments';

  @override
  String get momentsCreatorNotFound =>
      'Impossible de trouver les informations de ce créateur';

  @override
  String get momentCommentLoadFailed =>
      'Impossible de charger les commentaires. Veuillez réessayer plus tard';

  @override
  String get momentCollapseReplies => 'Masquer les réponses';

  @override
  String momentViewOtherReplies(int count) {
    return 'Voir $count autres réponses';
  }

  @override
  String get momentSwitchCommentIdentity =>
      'Changer d\'identité pour commenter';

  @override
  String get momentSendCommentTooltip => 'Envoyer le commentaire';

  @override
  String get momentShareCharactersLoadFailed =>
      'Impossible de charger les personnages de discussion. Veuillez réessayer plus tard';

  @override
  String get momentReportLoginRequired =>
      'Veuillez vous connecter avant de signaler cette publication';

  @override
  String get momentReportSubmitted =>
      'Le signalement a été envoyé. Nous allons l\'examiner';

  @override
  String get momentSelectShareCharacter =>
      'Choisissez un personnage avec lequel vous avez déjà discuté pour partager cette publication';

  @override
  String get momentTagCharacterUnavailable =>
      'Ce tag n\'est lié à aucun profil de personnage';

  @override
  String get momentCharacterNotFound =>
      'Impossible de trouver les données du personnage';

  @override
  String get appUpdateTitle => 'Nouvelle version disponible';

  @override
  String get appUpdateMessage =>
      'Une nouvelle version de LoveyDovey est disponible. Mettez l’application à jour pour profiter des dernières fonctionnalités et corrections.';

  @override
  String get appUpdateLater => 'Plus tard';

  @override
  String get appUpdateGo => 'Mettre à jour';

  @override
  String get appUpdateCurrentVersion => 'Version actuelle';

  @override
  String get appUpdateLatestVersion => 'Dernière version';

  @override
  String get appUpdateStoreOpenFailed =>
      'Impossible d’ouvrir la boutique pour le moment. Veuillez réessayer plus tard.';

  @override
  String get auth_error_requires_recent_login =>
      'Votre session a expiré. Veuillez vous reconnecter avant de modifier votre mot de passe.';

  @override
  String get auth_error_too_many_requests =>
      'Trop de tentatives. Veuillez réessayer plus tard.';

  @override
  String get auth_error_network_failed =>
      'La connexion réseau est actuellement instable. Veuillez réessayer plus tard.';

  @override
  String get change_password_failed =>
      'Échec de la modification du mot de passe. Veuillez réessayer plus tard.';

  @override
  String get change_password_account_not_found =>
      'Le compte actuellement connecté est introuvable. Veuillez vous reconnecter et réessayer.';

  @override
  String get change_password_not_password_account =>
      'Ce compte n’utilise pas la connexion par adresse e-mail et mot de passe. Son mot de passe ne peut donc pas être modifié ici.';

  @override
  String get change_password_same_as_current =>
      'Le nouveau mot de passe doit être différent du mot de passe actuel.';

  @override
  String get change_password_success_title => 'Mot de passe mis à jour';

  @override
  String get change_password_success_message =>
      'Votre nouveau mot de passe a bien été défini. Utilisez-le lors de votre prochaine connexion.';

  @override
  String get change_password_title => 'Modifier le mot de passe';

  @override
  String get change_password_security_title => 'Sécurité du compte';

  @override
  String get change_password_description =>
      'Saisissez d’abord votre mot de passe actuel pour confirmer votre identité, puis définissez un nouveau mot de passe de connexion.';

  @override
  String get change_password_current_label => 'Mot de passe actuel';

  @override
  String get change_password_current_required =>
      'Veuillez saisir votre mot de passe actuel';

  @override
  String get change_password_new_label => 'Nouveau mot de passe';

  @override
  String get change_password_new_required =>
      'Veuillez saisir un nouveau mot de passe';

  @override
  String get change_password_new_min_length =>
      'Le nouveau mot de passe doit contenir au moins 6 caractères';

  @override
  String get change_password_confirm_label =>
      'Confirmer le nouveau mot de passe';

  @override
  String get change_password_confirm_required =>
      'Veuillez saisir de nouveau votre nouveau mot de passe';

  @override
  String get change_password_mismatch =>
      'Les nouveaux mots de passe ne correspondent pas';

  @override
  String get change_password_hint =>
      'Le mot de passe doit contenir au moins 6 caractères. Après sa modification, utilisez le nouveau mot de passe lors de votre prochaine connexion sur vos autres appareils.';

  @override
  String get character_npc_add => '＋ Ajouter un personnage secondaire';

  @override
  String character_npc_added_count(int count) {
    return 'Personnages secondaires ajoutés : $count';
  }

  @override
  String get character_npc_unnamed => 'Personnage secondaire sans nom';

  @override
  String get character_npc_title => 'Paramètres des personnages secondaires';

  @override
  String get character_npc_description =>
      'Créez des personnages importants qui apparaîtront dans l’histoire afin d’enrichir l’univers du personnage.';

  @override
  String get character_npc_empty_title => 'Aucun personnage secondaire ajouté';

  @override
  String get character_npc_empty_description =>
      'Après en avoir ajouté, vous pourrez consulter, modifier et gérer leurs paramètres ici.';

  @override
  String character_npc_age(String age) {
    return '$age ans';
  }

  @override
  String character_npc_relationship_with_main(String relationship) {
    return 'Lien avec le personnage principal : $relationship';
  }

  @override
  String get character_management_login_required =>
      'Veuillez d’abord vous connecter';

  @override
  String get character_management_character_tab => 'Personnages';

  @override
  String get character_management_creator_tab => 'Créateurs';

  @override
  String get character_management_blocked_characters_empty =>
      'Les personnages avec lesquels vous interrompez le contact apparaîtront ici.';

  @override
  String get character_management_blocked_creators_load_failed =>
      'Échec du chargement des créateurs bloqués';

  @override
  String get character_management_blocked_creators_empty =>
      'Les créateurs que vous bloquez apparaîtront ici.';

  @override
  String get character_management_creator_fallback => 'Créateur';

  @override
  String get character_management_blocked_creator_status => 'Créateur bloqué';

  @override
  String get character_management_blocked_creator_description =>
      'Ses personnages publics et ceux qu’il ajoutera ultérieurement n’apparaîtront pas dans les recommandations.';

  @override
  String get character_management_unblock_creator_title =>
      'Débloquer le créateur';

  @override
  String character_management_unblock_creator_confirm(String creatorName) {
    return 'Voulez-vous vraiment débloquer « $creatorName » ?\n\nAprès le déblocage, ce créateur et ses personnages pourront de nouveau apparaître dans les recommandations. Les personnages que vous aviez bloqués individuellement resteront bloqués.';
  }

  @override
  String character_management_unblock_creator_success(String creatorName) {
    return '« $creatorName » a été débloqué';
  }

  @override
  String get character_management_unblock_creator_failed =>
      'Échec du déblocage. Veuillez réessayer plus tard';

  @override
  String get character_management_title => 'Gestion des personnages';

  @override
  String get character_management_subtitle =>
      'Gérez les personnages avec lesquels vous avez interrompu le contact';

  @override
  String get character_management_character_fallback => 'Personnage';

  @override
  String get character_management_blocked_character_status =>
      'Contact interrompu';

  @override
  String get character_management_blocked_character_description =>
      'Les conversations et notifications sont suspendues sans supprimer les données associées.';

  @override
  String character_management_unblock_character_confirm(String charName) {
    return 'Voulez-vous vraiment débloquer « $charName » ? Après le déblocage, le contenu associé pourra de nouveau apparaître.';
  }

  @override
  String get creator_follow_following_title => 'Créateurs que je suis';

  @override
  String get creator_follow_followers_title => 'Joueurs qui me suivent';

  @override
  String creator_follow_load_failed(String error) {
    return 'Échec du chargement : $error';
  }

  @override
  String get creator_follow_empty_following_title =>
      'Vous ne suivez encore aucun créateur';

  @override
  String get creator_follow_empty_followers_title =>
      'Vous n’avez encore aucun abonné';

  @override
  String get creator_follow_empty_following_description =>
      'Suivez les créateurs que vous appréciez depuis la fiche d’un personnage ou l’atelier des créateurs.';

  @override
  String get creator_follow_empty_followers_description =>
      'Les joueurs qui vous suivent apparaîtront ici.';

  @override
  String get creator_follow_unknown_player => 'Joueur inconnu';

  @override
  String creator_follow_player_id(String playerId) {
    return 'ID : $playerId';
  }

  @override
  String get creator_follow_no_player_id => 'ID de joueur non configuré';

  @override
  String get creator_follow_following => 'Suivi';

  @override
  String get creator_follow_unfollow_title => 'Ne plus suivre';

  @override
  String get creator_follow_unfollow_confirm =>
      'Voulez-vous vraiment ne plus suivre ce créateur ?';

  @override
  String get creator_follow_unfollow => 'Ne plus suivre';

  @override
  String interaction_history_load_failed(String error) {
    return 'Échec du chargement : $error';
  }

  @override
  String get creator_profile_report_creator => 'Signaler le créateur';

  @override
  String get creator_profile_block_creator => 'Bloquer le créateur';

  @override
  String get creator_profile_report_login_required =>
      'Veuillez vous connecter avant de signaler un créateur';

  @override
  String get creator_profile_report_self_not_allowed =>
      'Vous ne pouvez pas signaler votre propre profil de créateur';

  @override
  String creator_profile_report_reason_prompt1(String creatorName) {
    return 'Sélectionnez le motif du signalement de « $creatorName » :';
  }

  @override
  String get creator_profile_report_reason_inappropriate =>
      'Contenu inapproprié ou non conforme';

  @override
  String get creator_profile_report_reason_harassment =>
      'Harcèlement, attaques ou contenu haineux';

  @override
  String get creator_profile_report_reason_impersonation =>
      'Usurpation d’identité ou fausse identité';

  @override
  String get creator_profile_report_reason_spam =>
      'Contenu indésirable ou promotion malveillante';

  @override
  String get creator_profile_report_success =>
      'Votre signalement a bien été reçu. Merci de nous en avoir informés';

  @override
  String get creator_profile_report_failed =>
      'Échec de l’envoi du signalement. Veuillez réessayer plus tard';

  @override
  String get creator_profile_block_login_required =>
      'Veuillez vous connecter avant de bloquer un créateur';

  @override
  String get creator_profile_block_self_not_allowed =>
      'Vous ne pouvez pas vous bloquer vous-même';

  @override
  String creator_profile_block_confirm(String creatorName) {
    return 'Voulez-vous vraiment bloquer « $creatorName » ?\n\nAprès le blocage, vous ne verrez plus le profil public de ce créateur. Ses personnages actuellement publics seront également ajoutés à votre liste de blocage.';
  }

  @override
  String get creator_profile_block_confirm_button => 'Confirmer le blocage';

  @override
  String creator_profile_block_success(String creatorName) {
    return '« $creatorName » a été bloqué';
  }

  @override
  String get creator_profile_block_failed =>
      'Échec du blocage. Veuillez réessayer plus tard';

  @override
  String get creator_scene_edit_title_edit => 'Modifier la scène';

  @override
  String get creator_scene_edit_title_add => 'Ajouter une scène';

  @override
  String get creator_scene_edit_heading_edit =>
      'Ajustez le point de départ de cette histoire';

  @override
  String get creator_scene_edit_heading_add =>
      'Écrivez le début d’une nouvelle histoire';

  @override
  String get creator_scene_edit_scene_title_label => 'Titre de la scène';

  @override
  String get creator_scene_edit_scene_title_hint =>
      'Exemple : Retrouvailles par une nuit pluvieuse';

  @override
  String get creator_scene_edit_description_label => 'Description de la scène';

  @override
  String get creator_scene_edit_description_hint =>
      'Décrivez l’époque, le lieu, les relations et le contexte de l’histoire.';

  @override
  String get creator_scene_edit_opening_label => 'Ouverture du personnage';

  @override
  String get creator_scene_edit_opening_hint =>
      'Écrivez la première réaction ou la première réplique du personnage lorsqu’il entre dans cette histoire.';

  @override
  String get creator_scene_edit_opening_note =>
      'L’ouverture du personnage constituera le premier acte de cette scène. Les conversations suivantes continueront de respecter la personnalité d’origine du personnage.';

  @override
  String get creator_scene_edit_save_changes => 'Enregistrer les modifications';

  @override
  String get creator_scene_edit_save_scene => 'Enregistrer la scène';

  @override
  String get creator_scene_edit_error_title_required =>
      'Veuillez d’abord saisir le titre de la scène.';

  @override
  String get creator_scene_edit_error_description_required =>
      'Veuillez d’abord saisir la description de la scène.';

  @override
  String get creator_scene_edit_error_opening_required =>
      'Veuillez d’abord saisir l’ouverture du personnage.';

  @override
  String get creator_scene_edit_save_failed =>
      'Échec de l’enregistrement. Veuillez réessayer plus tard.';

  @override
  String get creator_scene_delete_title => 'Supprimer la scène ?';

  @override
  String get creator_scene_delete_target_fallback => 'cette scène';

  @override
  String creator_scene_delete_confirm(String sceneTitle) {
    return 'Voulez-vous vraiment supprimer « $sceneTitle » ? Cette action est irréversible.';
  }

  @override
  String get creator_scene_delete_failed =>
      'Échec de la suppression. Veuillez réessayer plus tard.';

  @override
  String get creator_scene_empty_title =>
      'Aucune scène de créateur pour le moment';

  @override
  String creator_scene_empty_description(String characterName) {
    return 'Créez des histoires alternatives pour $characterName\nafin que les joueurs puissent commencer par une autre histoire.';
  }

  @override
  String get creator_scene_add => 'Ajouter une scène';

  @override
  String get creator_scene_unnamed => 'Scène sans titre';

  @override
  String creator_scene_opening(String opening) {
    return 'Ouverture du personnage : $opening';
  }

  @override
  String get creator_scene_edit => 'Modifier';

  @override
  String get creator_scene_delete => 'Supprimer';

  @override
  String get creator_scene_title => 'Scènes des créateurs';

  @override
  String get creator_scene_character_unavailable =>
      'Les informations du personnage sont actuellement indisponibles.';

  @override
  String get creator_scene_load_failed =>
      'Échec du chargement des scènes. Veuillez réessayer plus tard.';

  @override
  String get creator_scene_heading =>
      'Créez différents débuts d’histoire pour le personnage';

  @override
  String get custom_scene_edit_heading_edit =>
      'Ajustez cette histoire qui n’appartient qu’à vous';

  @override
  String get custom_scene_edit_heading_add =>
      'Écrivez une histoire réservée à cette discussion';

  @override
  String get custom_scene_edit_description_hint =>
      'Décrivez l’époque, le lieu, les relations et la situation à partir de laquelle vous souhaitez commencer.';

  @override
  String get custom_scene_edit_note =>
      'Les scènes que vous créez ne comportent pas d’ouverture prédéfinie pour le personnage. Une fois la scène lancée, le personnage entrera dans l’histoire en fonction de sa description et de sa personnalité d’origine.';

  @override
  String get moment_create_no_mentionable_characters =>
      'Aucun personnage ne peut être mentionné pour le moment.';

  @override
  String get moment_create_mention_my_characters =>
      'Mentionner mes personnages';

  @override
  String get moment_create_no_matching_characters =>
      'Aucun personnage correspondant trouvé';

  @override
  String get moment_create_my_character => 'Mon personnage';

  @override
  String get moment_create_friend_character => 'Personnage d’un ami';

  @override
  String get moment_create_public_visibility_hint =>
      'La publication apparaîtra sur le mur des moments';

  @override
  String get moment_create_private_visibility_hint =>
      'Visible uniquement dans le cercle désigné';

  @override
  String get moment_create_add_image => 'Ajouter une image';

  @override
  String get moment_create_mention_character => 'Mentionner un personnage';

  @override
  String get moment_edit_content_hint => 'Partagez ce que vous ressentez...';

  @override
  String get moment_forward_chat_preview => '【Une publication a été partagée】';

  @override
  String get feedback_image_too_large =>
      'La taille de l’image ne doit pas dépasser 10 Mo';

  @override
  String get feedback_image_pick_failed =>
      'Impossible de sélectionner l’image. Veuillez réessayer plus tard';

  @override
  String get feedback_category_general => 'Problème général';

  @override
  String get feedback_category_bug => 'Signaler un bug';

  @override
  String get feedback_category_suggestion => 'Suggestion de fonctionnalité';

  @override
  String get feedback_category_flower => 'Problème de points Fleur';

  @override
  String get feedback_category_payment => 'Problème de recharge ou de paiement';

  @override
  String get feedback_category_ai_reply => 'Problème de réponse de l’IA';

  @override
  String get feedback_category_character_report => 'Signaler un personnage';

  @override
  String get feedback_category_moment_report => 'Signaler une publication';

  @override
  String get feedback_screenshot_required_error =>
      'Veuillez joindre une capture d’écran pour ce type de problème afin de nous aider à vérifier la situation';

  @override
  String get feedback_login_required =>
      'Veuillez vous connecter avant d’envoyer votre signalement';

  @override
  String get feedback_mail_received_title =>
      '【Dossier créé】Nous avons reçu votre signalement';

  @override
  String feedback_mail_received_body(String caseNumber) {
    return 'Nous avons reçu votre signalement et l’examinerons dès que possible.\n\nNuméro de dossier : $caseNumber\n\nSi notre service client apporte une réponse complémentaire, vous serez averti dans la messagerie de LoveyDovey.';
  }

  @override
  String get feedback_submit_success =>
      'Votre signalement a bien été envoyé. Merci pour vos commentaires !';

  @override
  String get feedback_submit_failed =>
      'Échec de l’envoi. Vérifiez votre connexion, puis réessayez';

  @override
  String get feedback_category_section_title => 'Type de problème';

  @override
  String get feedback_reported_content_title => 'Contenu signalé';

  @override
  String get feedback_screenshot_required_title =>
      'Capture du problème (obligatoire)';

  @override
  String get feedback_image_optional_title =>
      'Image supplémentaire (facultative)';

  @override
  String get feedback_screenshot_required_description =>
      'Veuillez joindre une capture d’écran montrant le problème afin que notre équipe puisse vérifier la situation.';

  @override
  String get feedback_image_optional_description =>
      'Si vous disposez d’une image pertinente, vous pouvez également la joindre pour faciliter la vérification.';

  @override
  String get feedback_footer_message =>
      'Vos commentaires nous aideront à continuer d’améliorer votre expérience de jeu. Merci !';

  @override
  String get feedback_select_image_semantics =>
      'Sélectionner une image pour le signalement';

  @override
  String get feedback_opening_gallery => 'Ouverture de la galerie…';

  @override
  String get feedback_select_image_upload =>
      'Appuyez ici pour sélectionner une image à importer';

  @override
  String get feedback_image_requirements =>
      'Formats JPG et PNG acceptés, 10 Mo maximum par image';

  @override
  String get feedback_submitting_semantics => 'Envoi en cours';

  @override
  String get feedback_submit_semantics => 'Envoyer le signalement';

  @override
  String get feedback_submit_button => 'Envoyer';

  @override
  String get feedback_remove_image => 'Supprimer l’image';

  @override
  String get feedback_selected_image => 'Image sélectionnée';

  @override
  String get feedback_change_image => 'Modifier';

  @override
  String get profile_backpack_title =>
      'Mon sac à dos et mes privilèges exclusifs';

  @override
  String get profile_backpack_total_spent => 'Lien romantique cumulé';

  @override
  String profile_backpack_total_spent_amount(int amount) {
    return 'NT\$ $amount';
  }

  @override
  String get profile_backpack_physical_gift_status =>
      'État de déverrouillage du coffret physique :';

  @override
  String get profile_backpack_vip_gift_title =>
      '【Amour suprême】Coffret VIP physique exclusif';

  @override
  String get profile_backpack_vip_gift_contents =>
      'Contient : une lettre manuscrite exclusive + une poupée à l’effigie du personnage + une lettre officielle de remerciement';

  @override
  String get profile_backpack_edit_shipping_info =>
      'Modifier les informations de livraison';

  @override
  String get profile_backpack_unlock_shipping_info =>
      'Déverrouillé ! Appuyez ici pour saisir vos informations de livraison';

  @override
  String get profile_backpack_shipping_registered =>
      'Votre adresse de livraison a bien été enregistrée. Nous préparerons votre cadeau dès que possible !';

  @override
  String profile_backpack_amount_remaining(int amount) {
    return 'Plus que NT\$ $amount pour déverrouiller la grande récompense physique !';
  }

  @override
  String get profile_backpack_hint =>
      'Astuce : vous pouvez consulter les autres apparences et cadres d’avatar dans votre sac à dos.';

  @override
  String get profile_backpack_close => 'Fermer';

  @override
  String get profile_physical_gift_title =>
      '【Amour suprême】Coffret physique déverrouillé';

  @override
  String get profile_physical_gift_description =>
      'Merci pour votre soutien exceptionnel envers « LoveyDovey » !\nVeuillez saisir vos informations de livraison ci-dessous. Nous vous enverrons une lettre manuscrite exclusive et une poupée à l’effigie du personnage :';

  @override
  String get profile_physical_gift_recipient_name =>
      'Nom légal complet du destinataire';

  @override
  String get profile_physical_gift_phone => 'Numéro de téléphone';

  @override
  String get profile_physical_gift_address =>
      'Adresse de livraison complète (code postal inclus)';

  @override
  String get profile_physical_gift_character_name =>
      'Nom du personnage dont vous souhaitez recevoir la poupée';

  @override
  String get profile_physical_gift_character_hint =>
      'Exemple : saisissez le nom du personnage';

  @override
  String get profile_physical_gift_fill_later => 'Remplir plus tard';

  @override
  String get profile_physical_gift_required_error =>
      'Veuillez renseigner toutes les informations de livraison ainsi que le nom du personnage souhaité !';

  @override
  String get profile_physical_gift_submit_success =>
      'Vos informations de livraison ont bien été envoyées ! Préparez-vous à recevoir notre surprise physique !';

  @override
  String get profile_physical_gift_confirm_submit => 'Confirmer l’envoi';

  @override
  String get profile_tooltip_announcement => 'Annonces';

  @override
  String get profile_tooltip_settings => 'Paramètres';

  @override
  String get profile_tooltip_backpack => 'Mon sac à dos';

  @override
  String get profile_backpack_menu_title => 'Mon sac à dos';

  @override
  String get profile_about_me_title => 'À propos de moi';

  @override
  String get profile_tab_bio_title => 'Présentation';

  @override
  String get profile_check_in_done => 'Présence enregistrée';

  @override
  String get profile_check_in => 'Enregistrer ma présence';

  @override
  String get profile_check_in_done_subtitle =>
      'Vous avez laissé votre empreinte aujourd’hui';

  @override
  String get profile_check_in_not_done_subtitle =>
      'Vous n’avez pas encore enregistré votre présence aujourd’hui';

  @override
  String get profile_likes_label => 'J’aime';

  @override
  String get profile_heartbeat_diary_subtitle =>
      'Notez vos instants de cœur battant';

  @override
  String get profile_create_scene => 'Créer une scène';

  @override
  String get profile_link_invalid => 'Le format du lien est incorrect';

  @override
  String get profile_link_open_failed => 'Impossible d’ouvrir ce lien';

  @override
  String get profile_link_default_name => 'Mon lien';

  @override
  String get profile_publish_moment_short => 'Écrire cet instant';

  @override
  String edit_profile_default_link_name(int index) {
    return 'Mon lien $index';
  }

  @override
  String get edit_profile_done => 'Terminé';

  @override
  String get edit_profile_social_links => 'Réseaux sociaux et liens';

  @override
  String get edit_profile_add_link => 'Ajouter un lien';

  @override
  String get edit_profile_link_name_hint => 'Nom du lien';

  @override
  String get edit_profile_link_url_hint => 'Saisissez le lien';

  @override
  String get theme_name_starlight => 'Violet étoilé';

  @override
  String get theme_name_sakura => 'Rose sakura';

  @override
  String get theme_name_ocean => 'Bleu océan';

  @override
  String get theme_name_sunset => 'Orange crépuscule';

  @override
  String get theme_name_mint => 'Menthe forestière';

  @override
  String get theme_name_midnight => 'Mode nocturne';

  @override
  String get theme_name_custom => 'Couleur personnalisée';

  @override
  String get theme_selection_choose_theme => 'Choisir la couleur du thème';

  @override
  String get theme_selection_title => 'Changer d’ambiance';

  @override
  String get theme_selection_description =>
      'Choisissez votre couleur préférée pour donner à LoveyDovey une ambiance qui vous ressemble.';

  @override
  String get theme_selection_preview => 'Aperçu';

  @override
  String get theme_selection_characters => 'Personnages';

  @override
  String get theme_selection_posts => 'Publications';

  @override
  String theme_selection_previewing(String themeName) {
    return 'Aperçu actuel : $themeName';
  }

  @override
  String get theme_selection_apply => 'Appliquer le thème';

  @override
  String get theme_selection_restore_default =>
      'Rétablir les paramètres par défaut';

  @override
  String get theme_selection_choose_color =>
      'Choisissez votre couleur exclusive';

  @override
  String theme_selection_applied(String themeName) {
    return '« $themeName » a été appliqué';
  }

  @override
  String get welcome_guide_help => 'Guide du jeu';

  @override
  String get welcome_guide_start => 'Commencer l’aventure';

  @override
  String get welcome_guide_next => 'Suivant';

  @override
  String get welcome_guide_welcome_title => 'Bienvenue dans « LoveyDovey »';

  @override
  String get welcome_guide_welcome_description =>
      'Ici, chaque rencontre peut devenir une histoire inoubliable. Nous espérons que « LoveyDovey » vous accompagnera dans la création de merveilleux souvenirs à deux.';

  @override
  String get welcome_guide_chat_title => 'Modes de discussion';

  @override
  String get welcome_guide_chat_description =>
      '« LoveyDovey » propose plusieurs modes de discussion, chacun offrant une expérience interactive différente.';

  @override
  String get welcome_guide_daily_title => 'Mode quotidien';

  @override
  String get welcome_guide_daily_description =>
      'Tenez-vous compagnie, partagez votre quotidien et profitez ensemble de conversations détendues.';

  @override
  String get welcome_guide_story_title => 'Mode histoire';

  @override
  String get welcome_guide_story_description =>
      'Faites avancer l’histoire du personnage et déverrouillez davantage d’intrigues et d’interactions exclusives.';

  @override
  String get welcome_guide_immersive_title => 'Mode immersif';

  @override
  String get welcome_guide_immersive_description =>
      'Profitez de conversations plus prenantes et immersives.';

  @override
  String get welcome_guide_chat_more =>
      'Pour en savoir plus sur les modes de discussion, consultez « Aide du jeu ».';

  @override
  String get welcome_guide_encounter_title => 'Rencontres';

  @override
  String get welcome_guide_encounter_description =>
      'Chaque personnage possède une personnalité, une histoire et une voix uniques. Lorsque vous rencontrez un personnage qui vous plaît, ajoutez-le comme ami pour discuter, interagir, partager votre quotidien et créer ensemble des souvenirs qui n’appartiennent qu’à vous.';

  @override
  String get welcome_guide_more_title => 'Plus de contenu';

  @override
  String get welcome_guide_more_description =>
      'Découvrez également les collections, les créateurs, la boutique et bien d’autres fonctionnalités. Consultez « Aide du jeu » pour en savoir plus.';

  @override
  String preference_selection_max_error(int count) {
    return 'Vous pouvez sélectionner jusqu’à $count préférences.';
  }

  @override
  String get preference_selection_save_failed =>
      'Impossible d’enregistrer vos préférences pour le moment. Veuillez réessayer plus tard.';

  @override
  String get preference_selection_title =>
      'Quel genre de personne aimeriez-vous rencontrer ?';

  @override
  String get preference_selection_description =>
      'Choisissez 3 à 5 types qui vous plaisent afin que LoveyDovey commence à mieux vous connaître.';

  @override
  String get preference_selection_recommendation_note =>
      'Les recommandations évolueront progressivement selon vos interactions afin de mieux correspondre à vos goûts.';

  @override
  String get preference_selection_selected => 'Sélectionné';

  @override
  String get preference_selection_start => 'Commençons ici';

  @override
  String get preference_group_personality => 'Personnalité et tempérament';

  @override
  String get preference_group_relationship_age => 'Relation・Différence d’âge';

  @override
  String get preference_group_story => 'Ambiance de l’histoire';

  @override
  String get preference_tag_gentle => 'Doux';

  @override
  String get preference_tag_cold => 'Distant';

  @override
  String get preference_tag_scheming => 'Calculateur';

  @override
  String get preference_tag_tsundere => 'Tsundere';

  @override
  String get preference_tag_loyal => 'Dévoué';

  @override
  String get preference_tag_yandere => 'Yandere';

  @override
  String get preference_tag_mysterious => 'Mystérieux';

  @override
  String get preference_tag_healing => 'Réconfortant';

  @override
  String get preference_tag_gap_moe => 'Contraste surprenant';

  @override
  String get preference_tag_older => 'Plus âgé';

  @override
  String get preference_tag_younger => 'Plus jeune';

  @override
  String get preference_tag_ceo => 'PDG autoritaire';

  @override
  String get preference_tag_school => 'Milieu scolaire';

  @override
  String get preference_tag_workplace => 'Milieu professionnel';

  @override
  String get preference_tag_ancient => 'Historique';

  @override
  String get preference_tag_nonhuman => 'Non-humain';

  @override
  String get encounter_load_failed =>
      'Échec du chargement des rencontres. Veuillez réessayer plus tard.';

  @override
  String get encounter_no_available_characters =>
      'Aucun personnage à rencontrer pour le moment';

  @override
  String get encounter_category_empty =>
      'Aucun personnage dans cette catégorie pour le moment';

  @override
  String get encounter_category_all => 'Tout';

  @override
  String get encounter_category_new_characters => 'Nouveaux personnages';

  @override
  String get encounter_category_xianxia => 'Xianxia';

  @override
  String get encounter_category_childhood_friend => 'Amis d’enfance';

  @override
  String get encounter_category_master_disciple => 'Maître et disciple';

  @override
  String get encounter_category_sweet_romance => 'Romance tendre';

  @override
  String get encounter_category_other => 'Autres';

  @override
  String get character_edit_tab_character_settings =>
      'Paramètres du personnage';

  @override
  String get character_edit_test => 'Tester';

  @override
  String get character_edit_supporting_basic_info => 'Informations générales';

  @override
  String get character_edit_supporting_main_setting =>
      'Relation avec le personnage principal';

  @override
  String get character_edit_supporting_main_description =>
      'Décrivez la relation entre ce personnage secondaire et le personnage principal, ainsi que sa place dans l’histoire.';

  @override
  String get character_edit_banner_preview_hint =>
      'Appuyez sur l’image pour l’afficher en grand';

  @override
  String get character_edit_main_photo_hint =>
      'La première image sera utilisée comme avatar principal';

  @override
  String get character_edit_other_photos => 'Autres photos du personnage';

  @override
  String get character_edit_photo_action_hint =>
      'Appuyez sur une photo pour la prévisualiser ; appuyez sur le crayon pour modifier ses paramètres';

  @override
  String character_edit_over_limit_warning(String label, String count) {
    return '$label dépasse la limite de $count caractères. Veuillez le corriger avant de publier.';
  }

  @override
  String get memo_notification_channel_name => 'Rappels du mémo';

  @override
  String get memo_notification_channel_description =>
      'Les personnages rappellent aux joueurs les mémos qu’ils ont programmés';

  @override
  String memo_notification_title(String characterName) {
    return '$characterName vous le rappelle';
  }

  @override
  String memo_notification_tsundere(String memoContent) {
    return 'Ce n’est pas que je m’inquiète pour toi, je ne veux simplement pas que tu oublies. N’oublie pas aujourd’hui : $memoContent';
  }

  @override
  String memo_notification_dominant(String memoContent) {
    return 'J’ai déjà noté ton emploi du temps. Termine à l’heure. N’oublie pas aujourd’hui : $memoContent';
  }

  @override
  String memo_notification_yandere(String memoContent) {
    return 'Tu n’as pas le droit d’oublier, d’accord ? Moi, je m’en souviendrai toujours. N’oublie pas aujourd’hui : $memoContent';
  }

  @override
  String memo_notification_gentle(String memoContent) {
    return 'J’avais peur que tu oublies en étant trop occupé, alors je voulais te le rappeler. N’oublie pas aujourd’hui : $memoContent';
  }

  @override
  String memo_notification_cold(String memoContent) {
    return 'J’ai quelque chose à te rappeler. N’oublie pas aujourd’hui : $memoContent';
  }

  @override
  String memo_notification_sunny(String memoContent) {
    return 'Hé, tu as encore quelque chose d’important à faire aujourd’hui ! N’oublie pas : $memoContent';
  }

  @override
  String memo_notification_lazy(String memoContent) {
    return 'Même si j’aimerais rester allongé, il faut quand même que je te le rappelle. N’oublie pas aujourd’hui : $memoContent';
  }

  @override
  String memo_notification_older(String memoContent) {
    return 'Sois sage et n’oublie pas ce que tu dois faire aujourd’hui. Souviens-toi : $memoContent';
  }

  @override
  String memo_notification_younger(String memoContent) {
    return 'Je l’ai bien retenu pour toi ! N’oublie pas aujourd’hui : $memoContent';
  }

  @override
  String memo_notification_mechanical(String memoContent) {
    return 'Rappel activé. Mission du jour : $memoContent';
  }

  @override
  String memo_notification_default(String memoContent) {
    return 'N’oublie pas aujourd’hui : $memoContent';
  }

  @override
  String get recommendation_load_failed =>
      'Impossible de charger les recommandations pour le moment. Veuillez réessayer plus tard.';

  @override
  String get recommendation_reload => 'Recharger';

  @override
  String get recommendation_empty =>
      'Aucun personnage à vous recommander pour le moment.';

  @override
  String get recommendation_title => 'Des rencontres choisies pour vous';

  @override
  String get recommendation_featured_title =>
      'Commencez par faire leur connaissance';

  @override
  String get recommendation_featured_subtitle =>
      'Nous vous présenterons d’abord les rencontres qui vous correspondent le mieux.';

  @override
  String get recommendation_matched_behavior_title =>
      'De plus en plus proche de vos goûts';

  @override
  String get recommendation_matched_initial_title =>
      'Selon vos préférences initiales';

  @override
  String get recommendation_matched_behavior_subtitle =>
      'À partir du quatrième jour, vos interactions récentes influenceront également le classement.';

  @override
  String get recommendation_matched_initial_subtitle =>
      'Pour le moment, nous utilisons les étiquettes choisies au départ pour affiner les résultats.';

  @override
  String get recommendation_explore_title => 'Vous pourriez aussi aimer';

  @override
  String get recommendation_explore_subtitle =>
      'Quelques découvertes aléatoires seront conservées afin que vous puissiez parfois rencontrer quelqu’un de différent.';

  @override
  String get recommendation_refreshing =>
      'Préparation de nouvelles rencontres pour vous……';

  @override
  String get recommendation_badge_for_you => 'Recommandé pour vous';

  @override
  String get recommendation_badge_featured => 'Rencontre sélectionnée';

  @override
  String get recommendation_badge_explore => 'Explorer';

  @override
  String get recommendation_default_occupation_hint =>
      'Jetez-y un œil : ce personnage pourrait bien être votre prochain coup de cœur.';

  @override
  String get recommendation_explore_fallback =>
      'Essayez quelque chose de différent : cela pourrait justement faire battre votre cœur.';

  @override
  String get recommendation_behavior_hint_similar_type =>
      'Vous vous attardez souvent sur ce type de personnage dernièrement';

  @override
  String get recommendation_behavior_hint_forming =>
      'Vos préférences d’interaction se précisent peu à peu';

  @override
  String get recommendation_behavior_hint_recent =>
      'Sélectionné selon vos interactions récentes';

  @override
  String recommendation_reason_liked_tags(String tags) {
    return 'Parce que vous aimez・$tags';
  }

  @override
  String get recommendation_reason_popular =>
      'De nombreuses personnes ont récemment consulté ce personnage';

  @override
  String get recommendation_reason_default =>
      'Ce sera peut-être votre prochaine belle rencontre';

  @override
  String get scene_delete_title => 'Supprimer la scène ?';

  @override
  String scene_delete_content(String title) {
    return 'Voulez-vous vraiment supprimer « $title » ? Cette action est irréversible.';
  }

  @override
  String get scene_unnamed => 'Scène sans titre';

  @override
  String get scene_cancel => 'Annuler';

  @override
  String get scene_delete => 'Supprimer';

  @override
  String get scene_delete_failed =>
      'Échec de la suppression. Veuillez réessayer plus tard.';

  @override
  String get scene_start_failed =>
      'Impossible de commencer la scène pour le moment. Veuillez réessayer plus tard.';

  @override
  String get scene_end_title => 'Terminer la scène ?';

  @override
  String get scene_end_content =>
      'Vous reviendrez à la discussion normale après avoir terminé la scène. L’historique actuel de la conversation ne sera pas supprimé.';

  @override
  String get scene_end_action => 'Terminer la scène';

  @override
  String get scene_ended => 'Scène terminée';

  @override
  String get scene_end_failed =>
      'Impossible de terminer la scène pour le moment. Veuillez réessayer plus tard.';

  @override
  String get scene_active_label => 'En cours';

  @override
  String scene_opening(String opening) {
    return 'Ouverture du personnage : $opening';
  }

  @override
  String get scene_edit => 'Modifier';

  @override
  String get scene_start => 'Commencer la scène';

  @override
  String get scene_creator_load_failed =>
      'Échec du chargement des scènes du créateur.';

  @override
  String get scene_creator_empty_title =>
      'Aucune scène du créateur pour le moment';

  @override
  String get scene_creator_empty_body =>
      'Le créateur de ce personnage n’a pas encore créé d’histoire supplémentaire.';

  @override
  String get scene_custom_load_failed =>
      'Échec du chargement des scènes personnalisées.';

  @override
  String get scene_custom_empty_title => 'Vous n’avez encore créé aucune scène';

  @override
  String get scene_custom_empty_body =>
      'Créez une histoire qui n’appartient qu’à vous dans cette discussion.';

  @override
  String get scene_add => 'Ajouter une scène';

  @override
  String get scene_title => 'Scènes';

  @override
  String get scene_tab_creator => 'Scènes du créateur';

  @override
  String get scene_tab_custom => 'Création personnelle';

  @override
  String get chat_book_player => 'Joueur';

  @override
  String get chat_book_title => 'Historique des conversations';

  @override
  String get chat_book_export_pdf => 'Exporter en PDF';

  @override
  String get chat_book_brand => '— LoveyDovey';

  @override
  String get chat_book_change_cover => 'Changer la couverture';

  @override
  String get chat_book_cover_subtitle =>
      'Nos instants partagés · Livre souvenir de conversations';

  @override
  String get chat_book_choose_cover =>
      'Choisir la couverture du livre souvenir';

  @override
  String get chat_book_initial_story => 'Histoire initiale';

  @override
  String chat_book_transcript_title(String characterName) {
    return '$characterName · Historique des conversations';
  }

  @override
  String chat_book_continuation(String name) {
    return '$name · Suite';
  }

  @override
  String get chat_book_previous_page => 'Page précédente';

  @override
  String get chat_book_next_page => 'Page suivante';

  @override
  String get chat_book_photo_message => '〔Photo〕';

  @override
  String get chat_book_audio_message => '〔Message vocal〕';

  @override
  String get chat_book_generic_message => '〔Message〕';

  @override
  String chat_book_export_failed(String error) {
    return 'Échec de l’exportation du PDF : $error';
  }

  @override
  String email_policy_open_failed(String title) {
    return 'Impossible d’ouvrir $title. Vérifiez votre connexion, puis réessayez.';
  }

  @override
  String email_policy_read_instruction(String title) {
    return 'Veuillez d’abord ouvrir et lire l’intégralité du document $title. Revenez ensuite dans « LoveyDovey » pour appuyer sur « J’ai lu et j’accepte ».';
  }

  @override
  String get email_policy_opening => 'Ouverture en cours……';

  @override
  String email_policy_read_full(String title) {
    return 'Lire l’intégralité de $title';
  }

  @override
  String email_policy_opened_ready(String title) {
    return 'Vous avez ouvert $title. Vous pouvez maintenant confirmer votre accord.';
  }

  @override
  String email_policy_not_opened(String title) {
    return 'Vous n’avez pas encore ouvert $title.';
  }

  @override
  String get email_policy_cancel_login => 'Annuler la connexion';

  @override
  String get email_policy_agree => 'J’ai lu et j’accepte';

  @override
  String get email_policy_status_check_failed =>
      'Impossible de vérifier l’état de votre accord pour le moment. Veuillez réessayer plus tard.';

  @override
  String get email_policy_login_notice =>
      'Lors de votre première connexion ou d’une mise à jour des conditions, vous devrez lire et accepter les Conditions d’utilisation et la Politique de confidentialité.';

  @override
  String get email_policy_refresh => 'Actualiser';

  @override
  String get email_policy_page_load_failed => 'Échec du chargement de la page';

  @override
  String get email_policy_check_network =>
      'Vérifiez votre connexion, puis réessayez.';

  @override
  String get email_policy_reload => 'Recharger';

  @override
  String get login_method_info_google_title => 'Connexion rapide avec Google';

  @override
  String get login_method_info_apple_title => 'Se connecter avec Apple';

  @override
  String get login_method_info_facebook_title => 'Se connecter avec Facebook';

  @override
  String get login_method_info_email_title => 'Compte LoveyDovey (e-mail)';

  @override
  String get login_method_info_email_provider => 'Compte LoveyDovey (e-mail)';

  @override
  String login_method_info_content(String providerName) {
    return 'Connectez-vous à « LoveyDovey » avec $providerName.\n\nÀ savoir :\n\n• $providerName et les autres méthodes de connexion utilisent des systèmes de comptes distincts.\n\n• Si vous créez un compte avec $providerName, veuillez continuer à vous connecter de la même manière.\n\n• Les données des personnages, l’historique des conversations et les achats ne sont pas partagés entre les différentes méthodes de connexion.\n\nNous vous recommandons de conserver la même méthode après votre première connexion afin d’éviter de créer des comptes distincts dont les données ne peuvent pas être partagées.';
  }

  @override
  String get login_method_info_got_it => 'Compris';

  @override
  String creator_studio_delete_failed(String error) {
    return 'Échec de la suppression : $error';
  }

  @override
  String get creator_studio_subtitle =>
      'Rassemblez vos idées, organisez vos personnages et donnez progressivement vie à vos créations';

  @override
  String creator_studio_load_failed(String error) {
    return 'Échec du chargement de l’atelier : $error';
  }

  @override
  String get creator_studio_add_character => 'Ajouter un personnage';

  @override
  String get creator_studio_public_title => 'Personnages publics';

  @override
  String get creator_studio_public_subtitle =>
      'Publiés et visibles par les autres joueurs';

  @override
  String get creator_studio_public_empty =>
      'Aucun personnage public pour le moment';

  @override
  String get creator_studio_private_title => 'Personnages privés';

  @override
  String get creator_studio_private_subtitle => 'Vous seul pouvez les voir';

  @override
  String get creator_studio_private_empty =>
      'Aucun personnage privé pour le moment';

  @override
  String get creator_studio_draft_title => 'Brouillons';

  @override
  String get creator_studio_draft_subtitle => 'Créations encore inachevées';

  @override
  String get creator_studio_draft_empty =>
      'Aucun brouillon inachevé pour le moment';

  @override
  String get creator_studio_draft_empty_title =>
      'Aucun brouillon pour le moment';

  @override
  String get creator_studio_draft_empty_hint =>
      'Lorsqu’une idée vous vient, notez-la d’abord ici';

  @override
  String get creator_studio_status_public => 'Public';

  @override
  String get creator_studio_status_private => 'Privé';

  @override
  String get creator_studio_status_draft => 'Brouillon';

  @override
  String get creator_studio_character_load_failed =>
      'Échec du chargement des données du personnage';

  @override
  String get creator_studio_delete_draft_tooltip => 'Supprimer le brouillon';

  @override
  String get creator_studio_unnamed_creator => 'Créateur sans nom';

  @override
  String get creator_studio_no_bio => 'Aucune présentation ajoutée';

  @override
  String get chat_input_tools => 'Outils';

  @override
  String get chat_input_expand_tools => 'Afficher les outils';

  @override
  String get chat_input_stop => 'Arrêter';

  @override
  String get chat_input_send => 'Envoyer';

  @override
  String get chat_side_menu_section_chat => 'Discussion';

  @override
  String get chat_side_menu_section_relationship => 'Relation';

  @override
  String get chat_side_menu_section_memory => 'Gestion des souvenirs';

  @override
  String get character_navigator_confidential_title => 'Dossier confidentiel';

  @override
  String get character_navigator_unavailable_message =>
      'Ce personnage est peut-être devenu privé, a été retiré de la plateforme, archivé pour non-respect des règles ou supprimé.';

  @override
  String get character_navigator_got_it => 'Compris';

  @override
  String get character_navigator_load_failed_title => 'Échec du chargement';

  @override
  String get character_navigator_load_failed_message =>
      'Les données du personnage sont temporairement indisponibles. Veuillez réessayer plus tard.';

  @override
  String get character_navigator_confirm => 'Confirmer';

  @override
  String get character_profile_add_bookmark => 'Enregistrer le personnage';

  @override
  String get character_profile_remove_bookmark => 'Retirer des favoris';

  @override
  String get character_profile_pronoun_female => 'Elle';

  @override
  String get character_profile_pronoun_male => 'Il';

  @override
  String get character_profile_pronoun_neutral => 'Iel';

  @override
  String get chat_home_pin_limit_reached =>
      'Vous pouvez épingler jusqu’à 3 discussions. Veuillez d’abord en désépingler une autre.';

  @override
  String get chat_home_pinned_success => 'Discussion épinglée';

  @override
  String get chat_home_unpinned_success => 'Discussion désépinglée';

  @override
  String chat_home_pin_update_failed(String error) {
    return 'Échec de la mise à jour de l’épinglage : $error';
  }

  @override
  String get chat_home_unpin => 'Désépingler';

  @override
  String get chat_home_pin => 'Épingler la discussion';

  @override
  String chat_home_time_label(String time) {
    return 'Heure : $time';
  }

  @override
  String get main_check_in_already_done =>
      'Vous avez déjà enregistré votre présence aujourd’hui';

  @override
  String get nav_recommend => 'Recommandations';

  @override
  String get moments_auto_reply_title =>
      'Autoriser l’IA à répondre automatiquement aux publications des joueurs';

  @override
  String get moments_auto_reply_description =>
      'Lorsque cette option est activée, le système peut choisir ce personnage pour répondre aux publications des joueurs.';

  @override
  String get mailOriginalQuestionLabel => 'Votre question initiale';

  @override
  String get hidden_moments_empty_hint =>
      'Aucune publication masquée pour le moment';

  @override
  String get moment_search_unavailable =>
      'La recherche est temporairement indisponible. Veuillez réessayer plus tard.';

  @override
  String get moment_search_hint =>
      'Rechercher des publications publiques, des personnages ou des créateurs';

  @override
  String get moment_search_instruction =>
      'Saisissez le contenu d’une publication, le nom d’un personnage ou celui d’un créateur';

  @override
  String get moment_search_no_results =>
      'Aucune publication publique correspondante trouvée';

  @override
  String get settingsErrorTitle => 'Une erreur est survenue';

  @override
  String get settingsChangePasswordSubtitle =>
      'Confirmez votre mot de passe actuel, puis définissez un nouveau mot de passe de connexion';

  @override
  String get settingsCreatorGuidelines => 'Règles pour les créateurs';

  @override
  String get settingsPlayGuide => 'Guide du jeu';

  @override
  String get language_selection_subtitle =>
      'Choisissez la langue que vous préférez';

  @override
  String get search_character_hint =>
      'Rechercher des personnages, créateurs, professions ou étiquettes';

  @override
  String get search_character_clear => 'Effacer';

  @override
  String get search_character_recent => 'Recherches récentes';

  @override
  String get search_character_load_failed =>
      'Échec du chargement des données de recherche. Veuillez réessayer plus tard.';

  @override
  String get search_character_popular => 'Les favoris du moment';

  @override
  String search_character_result_count(int count) {
    return '$count personnages trouvés';
  }

  @override
  String get shop_tab_monthly => 'Pass mensuel';

  @override
  String shop_joined_days(int days) {
    return 'Vous êtes dans LoveyDovey depuis $days jours';
  }

  @override
  String get shop_vip_tier_1_title => 'Coup de foudre';

  @override
  String get shop_vip_tier_1_reward =>
      '20 points Fleur + titre exclusif de débutant';

  @override
  String get shop_vip_tier_2_title => 'Frisson de lumière';

  @override
  String get shop_vip_tier_2_reward =>
      'Cadre d’avatar exclusif 【Frisson de lumière】';

  @override
  String get shop_vip_tier_3_title => 'Murmures sous les étoiles';

  @override
  String get shop_vip_tier_3_reward =>
      'Bulle de discussion exclusive + 50 points Fleur';

  @override
  String get shop_vip_tier_4_title => 'Crépuscule romantique';

  @override
  String get shop_vip_tier_4_reward => 'Icône d’application exclusive';

  @override
  String get shop_vip_tier_5_title => 'Cœur palpitant';

  @override
  String get shop_vip_tier_5_reward =>
      'Effet au toucher de l’écran (Lottie) + 100 points Fleur';

  @override
  String get shop_vip_tier_6_title => 'Serment éternel';

  @override
  String get shop_vip_tier_6_reward =>
      'Cadre d’avatar animé avancé + 200 points Fleur';

  @override
  String get shop_vip_tier_7_title => 'Rencontre des âmes';

  @override
  String get shop_vip_tier_7_reward =>
      'Effet animé de bulle de discussion + titre avancé exclusif';

  @override
  String get shop_vip_tier_8_title => 'Dévoué rien qu’à vous';

  @override
  String get shop_vip_tier_8_reward =>
      'Plaque nominative animée premium + 500 points Fleur';

  @override
  String get shop_vip_tier_9_title => 'Galaxie étincelante';

  @override
  String get shop_vip_tier_9_reward =>
      'Effet d’entrée Lottie exclusif + service client dédié';

  @override
  String get shop_vip_tier_10_title => 'Amour suprême';

  @override
  String get shop_vip_tier_10_reward =>
      '【Coffret VIP physique exclusif】 (Lettre manuscrite + poupée du personnage)';

  @override
  String get shop_vip_total_bond => 'Lien romantique cumulé';

  @override
  String get shop_vip_all_unlocked =>
      'Vous avez déverrouillé tous les privilèges premium !';

  @override
  String shop_vip_next_unlock(int amount) {
    return 'Rechargez encore NT\$ $amount pour déverrouiller le niveau suivant';
  }

  @override
  String get call_connecting => 'Connexion de l’appel...';

  @override
  String get call_listening_auto_send =>
      'Écoute en cours... (L’envoi sera automatique lorsque vous aurez fini de parler)';

  @override
  String get call_listening_release_to_send =>
      'Écoute en cours... (Relâchez pour envoyer)';

  @override
  String call_sending_transcript(String text) {
    return ' $text\n\n(Envoi en cours...)';
  }

  @override
  String get help_translation_fallback =>
      'Le guide du jeu n’est pas encore disponible dans cette langue. Il sera temporairement affiché en chinois traditionnel.';

  @override
  String get help_all_categories => 'Tout';

  @override
  String get help_subtitle_companion =>
      'Fonctionnalités quotidiennes et outils pratiques';

  @override
  String get help_subtitle_ai_chat =>
      'Discussion, voix et interactions intelligentes';

  @override
  String get help_subtitle_creation =>
      'Paramètres des personnages et fonctionnalités de création';

  @override
  String get help_subtitle_explore =>
      'Découverte des personnages et du contenu du jeu';

  @override
  String get help_subtitle_care =>
      'Compagnie bienveillante et attention au quotidien';

  @override
  String get help_subtitle_general =>
      'Fonctionnalités courantes et instructions d’utilisation';

  @override
  String get chat_interact_fun => 'Activités amusantes';

  @override
  String get memo_notification_permission_missing =>
      'Les notifications ne sont pas activées. Le mémo sera tout de même enregistré, mais aucun rappel système ne s’affichera.';

  @override
  String memo_saved_with_reminder(String characterName) {
    return 'Mémo enregistré. $characterName vous le rappellera !';
  }

  @override
  String get memo_saved_without_notification =>
      'Le mémo a été enregistré, mais les notifications ne sont pas activées.';

  @override
  String memo_updated_with_reminder(String characterName) {
    return 'Mémo mis à jour. $characterName vous le rappellera !';
  }

  @override
  String get memo_updated_without_notification =>
      'Le mémo a été mis à jour, mais l’autorisation d’envoyer des notifications n’est actuellement pas accordée.';

  @override
  String memo_load_error(String error) {
    return 'Une erreur est survenue lors du chargement des données : $error';
  }

  @override
  String get story_summary_content_required =>
      'Le contenu de l’histoire ne peut pas être vide';

  @override
  String get story_summary_edit_hint => 'Écrivez votre histoire...';

  @override
  String get profile_section_basic_info => 'Informations de base';

  @override
  String get profile_section_about_me => 'À propos de moi';

  @override
  String get dice_duel_you => 'Vous';

  @override
  String get dice_duel_result_saved => 'Résultat du duel enregistré !';

  @override
  String get dice_duel_rolling => 'L’énergie cosmique se rassemble...';

  @override
  String get butterfly_loading_connecting => 'Connexion au fil du temps...';

  @override
  String get character_block_login_required =>
      'Veuillez vous connecter avant de bloquer un personnage';

  @override
  String get character_block_self_forbidden =>
      'Vous ne pouvez pas bloquer un personnage que vous avez créé';

  @override
  String get character_block_title => 'Bloquer le personnage';

  @override
  String character_block_confirm_message(String characterName) {
    return 'Voulez-vous vraiment bloquer « $characterName » ?\n\nUne fois bloqué, ce personnage n’apparaîtra plus dans les contenus recommandés, notamment les Rencontres et les Moments.';
  }

  @override
  String get character_block_confirm => 'Confirmer le blocage';

  @override
  String character_block_success(String characterName) {
    return '« $characterName » a été bloqué';
  }

  @override
  String get character_block_failed =>
      'Échec du blocage du personnage. Veuillez réessayer plus tard';

  @override
  String get character_unblock_success => 'Le personnage a été débloqué';

  @override
  String get character_unblock_failed =>
      'Échec du déblocage du personnage. Veuillez réessayer plus tard';

  @override
  String get character_report_login_required =>
      'Veuillez vous connecter avant de signaler un personnage';

  @override
  String get character_report_self_forbidden =>
      'Vous ne pouvez pas signaler un personnage que vous avez créé';

  @override
  String get character_report_submitted =>
      'Le signalement a été envoyé. Nous allons l’examiner';

  @override
  String get character_report_open_failed =>
      'Impossible d’ouvrir la page de signalement. Veuillez réessayer plus tard';

  @override
  String chat_loader_error(String error) {
    return 'Échec du chargement : $error';
  }

  @override
  String get announcement_connection_failed =>
      'Échec de la connexion. Veuillez réessayer plus tard';

  @override
  String get announcement_latest => 'Nouveau';

  @override
  String announcement_published_at(String date) {
    return 'Date de publication : $date';
  }

  @override
  String get announcement_operations_team =>
      'Équipe d’exploitation de LoveyDovey';

  @override
  String get legal_creator_guidelines => 'Règles destinées aux créateurs';

  @override
  String get legal_refresh => 'Actualiser';

  @override
  String get legal_page_load_failed => 'Échec du chargement de la page';

  @override
  String get legal_check_connection_retry =>
      'Veuillez vérifier votre connexion Internet et réessayer.';

  @override
  String get legal_reload => 'Recharger';

  @override
  String get chat_web_purchase_unavailable =>
      'Les achats ne sont actuellement pas disponibles sur la version Web. Veuillez utiliser l’application LoveyDovey pour acheter des points Fleur ou un abonnement.';

  @override
  String get chat_dont_show_again => 'Ne plus afficher ce message';

  @override
  String get chat_menu_save_transcript =>
      'Enregistrer l’historique de discussion';

  @override
  String get chat_menu_reply_model => 'Modèle de réponse';

  @override
  String get chat_reply_model_menu_tip =>
      'Le modèle de réponse a été déplacé ! Vous pouvez maintenant le trouver dans le menu en haut à droite.';

  @override
  String get defaultProfileName => 'Profil par défaut';

  @override
  String get creator_social_links_manage => 'Gérer les liens sociaux';

  @override
  String get creator_social_links_title => 'Liens personnels et sociaux';

  @override
  String get creator_social_links_hint =>
      'Ajoutez les liens que vous souhaitez afficher publiquement sur votre page de créateur. Les champs laissés vides ne seront pas affichés.';

  @override
  String get creator_social_links_website => 'Site web personnel';

  @override
  String get creator_social_links_saved => 'Liens sociaux enregistrés';

  @override
  String get creator_social_links_load_failed =>
      'Échec du chargement des liens sociaux. Veuillez réessayer plus tard';

  @override
  String get creator_social_links_save_failed =>
      'Échec de l’enregistrement des liens sociaux. Veuillez réessayer plus tard';

  @override
  String get creator_social_links_open_failed => 'Impossible d’ouvrir ce lien';

  @override
  String get chat_regenerate_bottom_tip =>
      '« Régénérer » a été déplacé ici ! Utilisez ce bouton si vous souhaitez une autre réponse.';

  @override
  String get chat_continue_bottom_tip =>
      '« Continuer » a été déplacé ici ! Utilisez ce bouton pour laisser le personnage poursuivre.';

  @override
  String get languageSelectionSubtitle =>
      'Choisissez la langue que vous préférez utiliser';

  @override
  String get chatStatusBarTitle => 'Statut';

  @override
  String get chatStatusBarSubtitle =>
      'Choisissez les informations à afficher dans le chat';

  @override
  String get chatStatusMood => 'Humeur';

  @override
  String get chatStatusOutfit => 'Tenue';

  @override
  String get chatStatusRelationship => 'Relation';

  @override
  String get chatStatusThought => 'Pensées';

  @override
  String get chatStatusWeather => 'Météo';

  @override
  String get chatStatusCurrentState => 'État actuel';

  @override
  String get chatStatusAction => 'Action';

  @override
  String get chatStatusAffinity => 'Affinité';

  @override
  String get chatPreferenceTitle => 'Préférences de chat';

  @override
  String get chatPreferenceSubtitle =>
      'Ces réglages s’appliquent uniquement à ce chat et restent actifs jusqu’à ce que vous les modifiiez ou les effaciez.';

  @override
  String get chatPreferenceHint =>
      'Par exemple :\\nNe m’appelle pas bébé\\nFais des réponses plus courtes\\nN’ajoute pas trop souvent mes actions ou expressions';

  @override
  String get chatPreferenceClear => 'Effacer';

  @override
  String get chatSettingsDone => 'Terminé';

  @override
  String get chat_mode_resonance => 'Résonance';

  @override
  String get chat_mode_gemini_cost =>
      'Les 10 premières fois par jour sont gratuites, puis 1 point';

  @override
  String get chat_mode_gemini_desc =>
      'Idéal pour des échanges légers et une présence au quotidien.';

  @override
  String get chat_mode_story_cost => '5 points';

  @override
  String get chat_mode_immersive_cost => '7 points';

  @override
  String get chat_mode_resonance_cost => '10 points';

  @override
  String get chat_mode_resonance_desc =>
      'Développe plus finement les émotions, la tension relationnelle et les réactions du personnage.';

  @override
  String get chat_mode_gemini_cost_short => '1 fleur';

  @override
  String get chat_mode_story_cost_short => '5 fleurs';

  @override
  String get chat_mode_immersive_cost_short => '7 fleurs';

  @override
  String get chat_mode_resonance_cost_short => '10 fleurs';

  @override
  String get notification_channel_chat_description =>
      'Utilisé pour recevoir les dernières réponses des personnages et les rappels du jeu.';

  @override
  String get subscription_star_contract_name =>
      'Lianlian Shiguang · Pacte des étoiles';

  @override
  String moment_notification_comment_on_your_post(
      Object commentText, Object senderNickname) {
    return '$senderNickname a commenté votre publication : « $commentText »';
  }

  @override
  String get moment_notification_new_reply_title =>
      'Nouvelle réponse à votre publication ! 💬';

  @override
  String get moment_notification_character_popularity_title =>
      'La popularité du personnage explose ! 🔥';

  @override
  String get font_size_small => 'Petit';

  @override
  String get font_size_standard => 'Standard';

  @override
  String get font_size_slightly_large => 'Légèrement grand';

  @override
  String get font_size_large => 'Grand';

  @override
  String get font_size_extra_large => 'Très grand';

  @override
  String get font_selection_title => 'Police';

  @override
  String get font_selection_description =>
      'Choisissez la police la plus agréable pour lire les histoires et discuter.';

  @override
  String get font_size_title => 'Taille de police';

  @override
  String get font_selection_tagline =>
      'Écrivez à nouveau votre histoire avec celui que vous aimez.';

  @override
  String font_selection_applied_message(Object value1) {
    return '« $value1 » appliqué';
  }

  @override
  String get font_selection_local_storage_note =>
      'La police et la taille sont appliquées immédiatement et enregistrées sur cet appareil. Restaurer l’apparence par défaut rétablira « Shiguang Serif + Standard ».';

  @override
  String get inbox_customer_service_report => 'Signalement au support client';

  @override
  String get inbox_content_text_message_player_title_send =>
      'Titre envoyé par le joueur';

  @override
  String get inbox_content_text_message_player_content_send =>
      'Contenu envoyé par le joueur';

  @override
  String avatar_frame_equipped_message(Object value1) {
    return '« $value1 » équipé';
  }

  @override
  String get avatar_frame_unequip_frame_snackbar => 'Cadre d’avatar retiré';

  @override
  String get avatar_frame_unequip_frame_message_event =>
      'Cadre d’avatar d’événement';

  @override
  String get avatar_frame_message => 'Cadre d’avatar';

  @override
  String avatar_frame_load_failed(Object value1) {
    return 'Échec du chargement des cadres d’avatar : $value1';
  }

  @override
  String get avatar_frame_parse_frames_message_select =>
      'Choisissez le cadre d’avatar que vous souhaitez utiliser';

  @override
  String get avatar_frame_parse_frames_message_event =>
      'Les cadres d’avatar obtenus lors d’événements sont conservés définitivement et peuvent être changés ou retirés à tout moment.';

  @override
  String get avatar_frame_parse_frames_title =>
      'Ne pas utiliser de cadre d’avatar';

  @override
  String get avatar_frame_parse_frames_subtitle_avatar =>
      'Afficher l’avatar d’origine';

  @override
  String get avatar_frame_parse_frames_message_event_shop_redeem_current =>
      'Vous ne possédez encore aucun cadre d’avatar.\nLes cadres échangés dans la boutique d’événement apparaîtront ici.';

  @override
  String get avatar_frame_parse_frames_message_event_variant_b =>
      'Cadre d’avatar limité d’événement';

  @override
  String get background_settings_message => 'Arrière-plans limités';

  @override
  String get background_title_exclusive_photo_current =>
      'Aucune photo exclusive pour le moment';

  @override
  String get background_subtitle_unlock_character_photo =>
      'Les photos de personnage débloquées plus tard apparaîtront ici.';

  @override
  String get background_title_login =>
      'Connectez-vous pour voir les arrière-plans limités';

  @override
  String get background_subtitle_redeem_chat_event =>
      'Les arrière-plans de discussion obtenus lors d’événements sont enregistrés ici.';

  @override
  String get background_title =>
      'Vous n’avez encore obtenu aucun arrière-plan limité';

  @override
  String get background_subtitle_event_shop_redeem_chat =>
      'Les arrière-plans de discussion échangés dans la boutique d’événement apparaîtront ici.';

  @override
  String get background_is_limited_background_type_message_chat_event =>
      'Arrière-plan de discussion limité d’événement';

  @override
  String background_is_limited_background_type_message_current_chat(
      Object value1) {
    return 'Définir « $value1 » comme arrière-plan de la discussion actuelle ?';
  }

  @override
  String character_edit_message_character_settings(Object value1) {
    return '[Personnalité et paramètres du personnage]\n$value1';
  }

  @override
  String character_edit_message(Object value1) {
    return '[Ton et style de parole]\n$value1';
  }

  @override
  String character_edit_message_variant_b(Object value1) {
    return '[Interactions sociales et avec l’environnement]\n$value1';
  }

  @override
  String character_edit_save_to_draft_message_current_character(Object value1) {
    return 'Personnage principal actuel : 【$value1】\n';
  }

  @override
  String character_edit_message_back(Object result) {
    return '🚪 Retour à la ProfilePage d’origine : $result';
  }

  @override
  String character_edit_save_character_message(Object value1) {
    return '📦 Préparation de la migration de $value1 fragments de mémoire :';
  }

  @override
  String character_edit_message_complete(Object value1) {
    return '✅ Migration de $value1 fragments de mémoire terminée';
  }

  @override
  String character_edit_preload_first_voice_sample_message_background_start(
      Object voiceId) {
    return '⏳ Début du préchargement en arrière-plan de la première Voice : $voiceId';
  }

  @override
  String get character_edit_preload_first_voice_sample_message_update =>
      '⚠️ Liste de Voice mise à jour ; les anciens résultats de préchargement sont ignorés';

  @override
  String
      get character_edit_preload_first_voice_sample_message_background_complete =>
          '✅ Préchargement en arrière-plan de la première Voice terminé';

  @override
  String get character_edit_preload_first_voice_sample_message_failed =>
      '⚠️ Échec du préchargement de la première Voice :';

  @override
  String character_edit_preload_first_voice_sample_message(Object value1) {
    return '✅ Valeur renvoyée par matchVoiceFromBank : $value1';
  }

  @override
  String get character_edit_error_voice =>
      'Format de réponse du service vocal incorrect';

  @override
  String get character_edit_error_voice_variant_b =>
      'Le service vocal n’a pas renvoyé previews';

  @override
  String character_edit_message_success_voice_match(Object value1) {
    return '✅ $value1 voix correspondantes trouvées dans Voice Bank';
  }

  @override
  String get character_edit_message_failed_match =>
      '========== Échec de la recherche de correspondances dans Voice Bank ==========';

  @override
  String get character_edit_message_error_match =>
      '========== Erreur inconnue de correspondance dans Voice Bank ==========';

  @override
  String get character_edit_preview_voice_sample_error_preview =>
      'Format de réponse du service de préécoute incorrect';

  @override
  String get character_edit_preview_voice_sample_error_preview_variant_b =>
      'Les données audio de préécoute sont vides';

  @override
  String get character_edit_preview_voice_sample_error_failed_preview =>
      'Échec de l’analyse de l’audio de préécoute';

  @override
  String get character_edit_test_voice_settings_message_failed =>
      '========== Échec de testVoiceSettings ==========';

  @override
  String character_edit_confirm_voice_selection_message_selected(
      Object realVoiceId) {
    return '✅ Voice ID réel sélectionné : $realVoiceId';
  }

  @override
  String get character_edit_confirm_voice_selection_message_save_failed_select =>
      '========== Échec de l’enregistrement de la sélection Voice Bank ==========';

  @override
  String
      get character_edit_confirm_voice_selection_message_failed_voice_selected =>
          '========== Échec de la sélection de la voix Voice Bank ==========';

  @override
  String get character_to_map_message_creator => 'Créateur mystérieux';

  @override
  String get character_get_character_by_id_message_load_background_story =>
      'Chargement de l’histoire de fond...';

  @override
  String get character_get_character_by_id_message_sync =>
      'Synchronisation de l’histoire initiale...';

  @override
  String get character_get_character_by_id_message =>
      'Préparation de la première réplique...';

  @override
  String get character_get_character_by_id_message_background =>
      'Chargement de l’arrière-plan...';

  @override
  String get character_get_character_by_id_message_load =>
      'Chargement de l’univers...';

  @override
  String get character_get_character_by_id_message_load_settings =>
      'Chargement des paramètres principaux du personnage...';

  @override
  String get character_get_character_by_id_message_variant_b =>
      'Chargement de la personnalité...';

  @override
  String get character_get_character_by_id_message_appearance =>
      'Chargement de la description physique...';

  @override
  String get character_get_character_by_id_message_variant_c =>
      'Chargement du style de parole...';

  @override
  String get character_get_character_by_id_message_load_variant_b =>
      'Pas encore chargé';

  @override
  String get character_get_character_by_id_message_variant_d => 'Inconnu';

  @override
  String get character_get_character_by_id_message_load_variant_c =>
      'Chargement des exemples de dialogue...';

  @override
  String get character_get_character_by_id_message_variant_e =>
      'Première rencontre';

  @override
  String get character_get_character_by_id_message_variant_f => 'Connaissance';

  @override
  String get character_get_character_by_id_message_variant_g => 'Flirt';

  @override
  String get chat_input_message_sticker => 'Sticker';

  @override
  String get chat_text =>
      'Vous avez atteint la limite de discussions gratuites d’aujourd’hui';

  @override
  String get chat_message_flowers_today_continue =>
      'Vous avez utilisé les 10 discussions gratuites d’aujourd’hui.\n\nÀ partir de maintenant, chaque discussion coûte 1 Fleur. Continuer ?';

  @override
  String get chat_text_continue => 'Accepter et continuer';

  @override
  String get chat_empty_message_label_current_sticker =>
      'Aucun sticker n’est disponible pour le moment.';

  @override
  String get chat_empty_message_label_sticker =>
      'Aucun sticker utilisé récemment';

  @override
  String get chat_empty_message_label_sticker_variant_b =>
      'Aucun sticker favori';

  @override
  String get chat_empty_message_label_current_sticker_variant_b =>
      'Aucun sticker n’est disponible pour le moment';

  @override
  String get chat_empty_message_sticker => 'Mes stickers';

  @override
  String get chat_empty_message => 'Récemment utilisés';

  @override
  String get chat_empty_message_variant_b => 'Favoris';

  @override
  String get chat_send_sticker_message_current_unavailable_sticker =>
      'Ce sticker est actuellement indisponible';

  @override
  String chat_message_theater(Object sceneTitle) {
    return '—— Théâtre・$sceneTitle ——';
  }

  @override
  String get chat_handle_regenerate_button_message_character_reply_again =>
      'La réponse précédente du personnage sera régénérée.';

  @override
  String creator_profile_reason_tile_message_report_select_reason(
      Object creatorName) {
    return 'Choisissez la raison du signalement de « $creatorName » :';
  }

  @override
  String get widget_key_message => 'Statut';

  @override
  String get widget_key_message_variant_b => 'Lieu';

  @override
  String get widget_label_character =>
      'Aucun statut de personnage pour le moment';

  @override
  String get widget_format_post_time_label_moment_latest =>
      'Dernière publication';

  @override
  String get widget_format_post_time_label_update_moment =>
      'Publication mise à jour à l’instant';

  @override
  String widget_format_post_time_label_minutes_ago_update_moment(
      Object value1) {
    return 'Publication mise à jour il y a $value1 minutes';
  }

  @override
  String widget_format_post_time_label_hours_ago_update_moment(Object value1) {
    return 'Publication mise à jour il y a $value1 heures';
  }

  @override
  String get widget_format_post_time_label_update_moment_days =>
      'Publication mise à jour hier';

  @override
  String widget_format_post_time_label_update_moment_days_ago(Object value1) {
    return 'Publication mise à jour il y a $value1 jours';
  }

  @override
  String widget_format_post_time_label_update_moment_variant_b(
      Object value1, Object value2) {
    return 'Publication mise à jour le $value1/$value2';
  }

  @override
  String get widget_format_post_time_message_share_photo =>
      'A partagé une photo';

  @override
  String get widget_format_post_time_message_update_moment =>
      'A publié une mise à jour';

  @override
  String get widget_format_post_time_message_current_character_moment =>
      'Aucune publication du personnage pour le moment';

  @override
  String get widget_extract_daily_quote_message => 'Lieu :';

  @override
  String get widget_format_daily_quote_time_message_today =>
      'Aucune phrase du jour pour le moment';

  @override
  String get widget_load_period_care_state_message_today =>
      '« Ne te force pas trop aujourd’hui. Je reste avec toi, on prend notre temps. »';

  @override
  String widget_load_period_care_state_message_period_days(Object dayCount) {
    return 'Jour $dayCount des règles';
  }

  @override
  String get widget_load_period_care_state_message_days =>
      '« Ces jours-ci, essaie de te coucher un peu plus tôt. Ne t’épuise pas. »';

  @override
  String get widget_load_period_care_state_message_today_start =>
      'Prévu pour commencer aujourd’hui';

  @override
  String widget_load_period_care_state_message_days_variant_b(
      Object daysUntil) {
    return 'Prévu dans $daysUntil jours';
  }

  @override
  String get widget_load_period_care_state_message_today_variant_b =>
      '« Tu as beaucoup donné. Prends bien soin de toi aujourd’hui. »';

  @override
  String get widget_load_period_care_state_message_period_end =>
      'Les règles viennent de se terminer';

  @override
  String get widget_load_period_care_state_message_today_variant_c =>
      '« Pense aussi à bien prendre soin de toi aujourd’hui. »';

  @override
  String get widget_load_period_care_state_message_current_reminder =>
      'Aucun rappel particulier du cycle pour le moment';

  @override
  String get widget_load_period_care_state_message =>
      'Pas encore assez d’historique du cycle';

  @override
  String get widget_parse_character_birthday_message => 'Année';

  @override
  String get widget_parse_character_birthday_message_variant_b => 'Mois';

  @override
  String get widget_build_birthday_countdown_lines_message_character_birthday =>
      'Anniversaire du personnage';

  @override
  String get widget_build_birthday_countdown_lines_message_birthday_settings =>
      'Anniversaire non défini';

  @override
  String widget_build_birthday_countdown_lines_message_birthday_countdown(
      Object birthdayLabel) {
    return 'Jusqu’à son anniversaire・$birthdayLabel';
  }

  @override
  String get widget_build_birthday_countdown_lines_message_today =>
      'C’est aujourd’hui';

  @override
  String widget_build_birthday_countdown_lines_message_days(Object days) {
    return 'Plus que $days jours';
  }

  @override
  String get widget_build_birthday_countdown_lines_message =>
      'Depuis votre rencontre';

  @override
  String get widget_build_birthday_countdown_lines_message_variant_b =>
      'Aucun souvenir de rencontre pour le moment';

  @override
  String widget_build_birthday_countdown_lines_message_days_variant_b(
      Object value1) {
    return '$value1 jours';
  }

  @override
  String get widget_build_birthday_countdown_lines_message_variant_c =>
      'Jour important';

  @override
  String get widget_build_birthday_countdown_lines_message_date_select =>
      'Aucune date sélectionnée';

  @override
  String widget_build_birthday_countdown_lines_message_elapsed_days(
      Object value1) {
    return 'Il y a $value1 jours';
  }

  @override
  String get widget_settings_remove_title_character_latest =>
      'Dernière publication du personnage';

  @override
  String get widget_settings_remove_subtitle_moment_latest =>
      'Voyez sa dernière actualité sans ouvrir l’app.';

  @override
  String get widget_settings_remove_title_period =>
      'Accompagnement pendant les règles';

  @override
  String get widget_settings_remove_subtitle_character_end =>
      'Un peu plus d’attention de votre personnage avant, pendant et après vos règles.';

  @override
  String get widget_settings_remove_title => 'Phrase du jour';

  @override
  String get widget_settings_remove_subtitle_days =>
      'Chaque jour, une phrase vous attendra sur l’écran d’accueil.';

  @override
  String get widget_settings_remove_title_reminder => 'Anniversaires / Rappels';

  @override
  String get widget_settings_remove_subtitle_character_birthday_reminder =>
      'Souvenez-vous ensemble du jour de votre rencontre et des anniversaires, et laissez le personnage vous rappeler les choses importantes.';

  @override
  String get widget_settings_remove_title_character => 'Statut du personnage';

  @override
  String get widget_settings_remove_subtitle_chat_latest_mood =>
      'Affichez sur l’écran d’accueil l’humeur, le statut et le lieu les plus récents de la discussion.';

  @override
  String get widget_settings_size_label => 'Moyen';

  @override
  String get widget_settings_size_label_message_send =>
      'La demande d’ajout à l’écran d’accueil a été envoyée.';

  @override
  String get widget_settings_size_label_message_try_again_later_failed =>
      'Impossible d’ajouter à l’écran d’accueil. Réessayez plus tard.';

  @override
  String get widget_settings_edit_saved_widget_message_character_reminder_again =>
      'L’ancien « Rappel de tâches du personnage » a été intégré à « Anniversaires / Rappels ». Veuillez le recréer.';

  @override
  String get widget_settings_delete_saved_widget_title_delete_small =>
      'Supprimer le widget ?';

  @override
  String
      widget_settings_delete_saved_widget_message_stop_display_long_press_home_after_delete(
          Object value1, Object value2) {
    return 'Supprimer « $value1・$value2 » ?\n\nAprès suppression, ce widget cessera d’afficher le contenu du personnage et indiquera au joueur d’appuyer longuement sur l’écran d’accueil pour le retirer.';
  }

  @override
  String get widget_settings_delete_saved_widget_message_delete_settings_small =>
      'Les paramètres du widget ont été supprimés ; le widget correspondant sur l’écran d’accueil a été désactivé.';

  @override
  String get widget_settings_message_desktop_widget =>
      'Widgets de l’écran d’accueil';

  @override
  String get widget_settings_message_character_days =>
      'Laissez votre personnage préféré vous accompagner chaque jour.';

  @override
  String get widget_settings_message_small => 'Mes widgets';

  @override
  String get widget_settings_message_desktop_widget_variant_b =>
      'Aucun widget sur l’écran d’accueil pour le moment';

  @override
  String get widget_settings_message_character_reminder =>
      'Choisissez un personnage préféré et affichez ses rappels, publications ou son statut sur l’écran d’accueil.';

  @override
  String widget_settings_message_size(Object value1) {
    return 'Taille $value1';
  }

  @override
  String get widget_settings_tooltip => 'Ajouter à l’écran d’accueil';

  @override
  String get widget_settings_tooltip_small => 'Modifier le widget';

  @override
  String get widget_settings_tooltip_delete_small => 'Supprimer le widget';

  @override
  String get widget_settings_message_desktop_widget_variant_c =>
      'Ajouter un widget à l’écran d’accueil';

  @override
  String get widget_settings_message_character_photo_content_select_small =>
      'Chaque widget peut choisir indépendamment un personnage, sa photo et le contenu à afficher. Vous pouvez aussi placer plusieurs personnages en même temps sur l’écran d’accueil.';

  @override
  String get widget_settings_desktop_type_selection_message_select_small =>
      'Choisir un widget';

  @override
  String get widget_settings_desktop_type_selection_message_select =>
      'Commencez par choisir comment vous souhaitez que votre personnage vous accompagne sur l’écran d’accueil.';

  @override
  String
      get widget_settings_go_to_photo_step_message_try_again_later_failed_load_character_photo =>
          'Échec du chargement des photos du personnage. Réessayez plus tard.';

  @override
  String get widget_settings_message_character_select =>
      'Choisir un personnage';

  @override
  String get widget_settings_message_character_friend_days =>
      'Seuls les personnages que vous avez ajoutés en amis ou avec lesquels vous avez déjà discuté sont affichés.';

  @override
  String get widget_settings_hint_character_search =>
      'Rechercher des personnages';

  @override
  String get widget_settings_message_try_again_later_failed_load_character =>
      'Échec du chargement des personnages. Réessayez plus tard.';

  @override
  String get widget_settings_message_current_character_chat_friend_add =>
      'Aucun personnage correspondant pour le moment. Discutez d’abord avec un personnage ou ajoutez-le en ami.';

  @override
  String get widget_settings_message_character_photo_select =>
      'Suivant・Choisir une photo du personnage';

  @override
  String
      get widget_settings_desktop_photo_selection_message_character_photo_select =>
          'Choisir une photo du personnage';

  @override
  String
      widget_settings_desktop_photo_selection_message_current_affection_unlocked_photo(
          Object value1) {
    return 'Affinité actuelle $value1・Les photos débloquées peuvent être utilisées directement.';
  }

  @override
  String
      get widget_settings_desktop_photo_selection_message_current_character_photo =>
          'Ce personnage n’a actuellement aucune photo disponible.';

  @override
  String
      widget_settings_desktop_photo_selection_message_required_affection_unlock_photo(
          Object value1) {
    return 'Une affinité de $value1 est requise pour débloquer cette photo.';
  }

  @override
  String get widget_settings_message_photo_public => 'Photo publique';

  @override
  String widget_settings_message_unlock(Object value1) {
    return 'Débloqué à l’affinité $value1';
  }

  @override
  String widget_settings_message_unlocked(Object value1) {
    return 'Débloqué・Affinité $value1';
  }

  @override
  String get widget_settings_message_content_settings =>
      'Suivant・Configurer le contenu affiché';

  @override
  String get widget_settings_open_preview_message_player_select =>
      'Veuillez d’abord sélectionner un événement / une tâche créé(e) par un joueur.';

  @override
  String get widget_settings_pick_custom_memo_event_message_login_account =>
      'Veuillez d’abord vous connecter.';

  @override
  String
      get widget_settings_pick_custom_memo_event_message_memo_current_character =>
          'Ce personnage n’a encore aucun événement / mémo.';

  @override
  String get widget_settings_pick_custom_memo_event_message_player_select =>
      'Sélectionner un événement créé par un joueur';

  @override
  String get widget_settings_message_try_again_later_failed_load =>
      'Échec du chargement des événements. Réessayez plus tard.';

  @override
  String get widget_settings_message_content_settings_variant_b =>
      'Configurer le contenu affiché';

  @override
  String get widget_settings_subtitle_content =>
      'Ajustez ce que vous souhaitez voir sur l’écran d’accueil.';

  @override
  String get widget_settings_message_small_variant_b =>
      'Suivant・Aperçu du widget';

  @override
  String get widget_settings_title => 'Affichage des publications';

  @override
  String get widget_settings_title_variant_b =>
      'Afficher l’image de la publication';

  @override
  String get widget_settings_title_variant_c => 'Afficher le nombre de J’aime';

  @override
  String get widget_settings_title_comment =>
      'Afficher le nombre de commentaires';

  @override
  String get widget_settings_title_variant_d => 'Confidentialité et présence';

  @override
  String get widget_settings_title_variant_e => 'Mode confidentialité';

  @override
  String get widget_settings_subtitle_period_character =>
      'L’écran d’accueil affiche uniquement l’attention du personnage sans montrer directement les informations sur les règles.';

  @override
  String get widget_settings_title_variant_f => 'Mode détaillé';

  @override
  String get widget_settings_subtitle_end =>
      'Peut afficher l’état du cycle : bientôt, en cours ou tout juste terminé.';

  @override
  String get widget_settings_title_variant_g => 'Afficher l’état du cycle';

  @override
  String get widget_settings_title_time => 'Afficher l’heure';

  @override
  String get widget_settings_title_update => 'Méthode de mise à jour';

  @override
  String get widget_settings_message_update_days =>
      'Mettre à jour une fois par jour';

  @override
  String get widget_settings_message_update =>
      'Mettre à jour à chaque ouverture de l’app';

  @override
  String get widget_settings_text_update =>
      'Mettre à jour après l’ouverture de l’app';

  @override
  String get widget_settings_title_content => 'Contenu d’anniversaire';

  @override
  String get widget_settings_title_days => 'Jours depuis la rencontre';

  @override
  String get widget_settings_subtitle_character_today_days =>
      'Affiche le nombre de jours depuis votre rencontre avec le personnage jusqu’à aujourd’hui.';

  @override
  String get widget_settings_subtitle_character_birthday =>
      'Affiche le temps restant avant l’anniversaire du personnage.';

  @override
  String get widget_settings_title_player =>
      'Événement / tâche créé(e) par le joueur';

  @override
  String get widget_settings_message_memo_character_select_reminder =>
      'Choisissez un événement ou une tâche dans les mémos / rappels de ce personnage.';

  @override
  String widget_settings_message_selected(Object _selectedMemoContent) {
    return 'Sélectionné : $_selectedMemoContent';
  }

  @override
  String get widget_settings_message_select =>
      'Sélectionnez jusqu’à 3 éléments';

  @override
  String get widget_settings_message_character =>
      'Le statut du personnage peut afficher jusqu’à 3 éléments.';

  @override
  String get widget_settings_message_small_variant_c => 'Aperçu du widget';

  @override
  String get widget_settings_title_confirm => 'Vérification finale';

  @override
  String get widget_settings_subtitle_large =>
      'Voyez d’abord à quoi cela ressemblera approximativement sur l’écran d’accueil.';

  @override
  String get widget_settings_title_size => 'Taille';

  @override
  String get widget_settings_title_variant_h => 'Disposition';

  @override
  String get widget_settings_label_photo => 'Photo plein écran';

  @override
  String get widget_settings_label_character => 'Carte de personnage';

  @override
  String get widget_settings_message_sync => 'Synchronisation…';

  @override
  String get widget_settings_message_desktop_widget_add =>
      'Ajouter un widget à l’écran d’accueil';

  @override
  String get widget_settings_sample_lines_message_today_end =>
      '« Aujourd’hui, j’ai fini un peu plus tôt que prévu. »';

  @override
  String get widget_settings_sample_lines_message_days =>
      '« Ne te force pas trop ces jours-ci. »';

  @override
  String get widget_settings_sample_lines_message_period => 'Règles en cours';

  @override
  String get widget_settings_sample_lines_message_today =>
      '« Repose-toi un peu plus aujourd’hui. »';

  @override
  String get widget_settings_sample_lines_message_today_variant_b =>
      '« N’oublie pas de bien manger aujourd’hui aussi. »';

  @override
  String get widget_settings_sample_lines_label_birthday_countdown =>
      'Jusqu’à son anniversaire';

  @override
  String get widget_settings_sample_lines_label_days => 'Plus que 12 jours';

  @override
  String get widget_settings_sample_lines_label_days_variant_b => '128 jours';

  @override
  String get widget_settings_sample_lines_message_mood =>
      'Humeur｜Un peu fatigué';

  @override
  String get widget_settings_sample_lines_message_end =>
      'Statut｜Vient de finir le travail';

  @override
  String get widget_settings_sample_lines_message => 'Lieu｜En bas du bureau';

  @override
  String get widget_settings_sample_lines_message_variant_b =>
      'Relation｜Partenaire';

  @override
  String get widget_settings_sample_lines_message_variant_c =>
      'Tenue｜Pull en maille gris clair';

  @override
  String get widget_settings_sample_lines_message_days_variant_b =>
      'Météo｜Un peu frais';

  @override
  String get widget_settings_sample_lines_message_variant_d =>
      'Pensée｜J’ai envie de te voir plus tôt';

  @override
  String get widget_settings_sample_lines_message_variant_e =>
      'Action｜Range le bureau';

  @override
  String get widget_settings_sample_lines_message_affection =>
      'Affinité｜Calme et proche';

  @override
  String get edit_profile_message => 'Décoration du profil';

  @override
  String get edit_profile_message_current => 'Non utilisé actuellement';

  @override
  String
      get event_memory_character_load_characters_message_login_character_select =>
          'Veuillez vous connecter avant de choisir un personnage';

  @override
  String get event_memory_character_center_message_memory_select =>
      'Choisissez avec qui vous souhaitez garder ce souvenir';

  @override
  String get event_memory_character_center_message_character_friend_add =>
      'Seuls les personnages que vous avez créés et ceux que vous avez ajoutés en amis apparaîtront ici.';

  @override
  String get event_memory_character_center_message_current_character_select =>
      'Aucun personnage n’est disponible pour le moment';

  @override
  String get event_memory_character_center_message_public_character_character_friend_add =>
      'Créez votre propre personnage ou ajoutez d’abord en ami un personnage public qui vous plaît.';

  @override
  String get event_memory_character_message_character_select =>
      'Veuillez d’abord sélectionner un personnage';

  @override
  String event_memory_character_message_continue(Object value1) {
    return 'Continuer avec $value1';
  }

  @override
  String get event_memory_character_card_message_private => 'Le mien・Privé';

  @override
  String get event_memory_character_error_label_load_again => 'Recharger';

  @override
  String
      get event_memory_collection_show_collection_intro_if_needed_message_collection =>
          'Collection Shiguang';

  @override
  String get event_memory_collection_show_collection_intro_if_needed_message_collection_content =>
      'Voici votre liste de collection, où vous pouvez voir tout ce que vous avez sauvegardé.';

  @override
  String get event_memory_collection_text_collection_login =>
      'Veuillez vous connecter pour voir votre collection';

  @override
  String get event_memory_collection_message_memory => 'Souvenirs';

  @override
  String get event_memory_collection_message_chat_background =>
      'Arrière-plans de discussion';

  @override
  String get event_memory_collection_message_avatar_frame_collection =>
      'Aucun cadre d’avatar collectionné pour le moment';

  @override
  String get event_memory_collection_message_avatar_frame =>
      'Les cadres d’avatar limités obtenus plus tard apparaîtront ici.';

  @override
  String get event_memory_collection_message_collection_sticker =>
      'Aucun sticker collectionné pour le moment';

  @override
  String get event_memory_collection_message_sticker =>
      'Les stickers collectionnés plus tard seront stockés ici.';

  @override
  String get event_memory_collection_message_collection_chat_background =>
      'Aucun arrière-plan de discussion collectionné pour le moment';

  @override
  String get event_memory_collection_message_chat_background_variant_b =>
      'Les arrière-plans de discussion limités obtenus plus tard apparaîtront ici.';

  @override
  String get event_memory_collection_tab_title_collection_temporary =>
      'Impossible de charger la collection pour le moment';

  @override
  String get event_memory_collection_tab_title_collection_memory =>
      'Aucun souvenir collectionné pour le moment';

  @override
  String get event_memory_collection_tab_subtitle_limited_memory_complete =>
      'Après avoir terminé un souvenir limité, vous pourrez garder ici vos moments préférés.';

  @override
  String get event_memory_collection_item_card_label => 'Objet limité';

  @override
  String get event_memory_collection_confirm_delete_owned_item_message_delete =>
      'Supprimer l’objet limité ?';

  @override
  String
      event_memory_collection_confirm_delete_owned_item_message_after_delete_unavailable(
          Object _itemTypeLabel) {
    return 'Après suppression, vous ne pourrez plus utiliser ce $_itemTypeLabel,';
  }

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_collection =>
          'et il n’apparaîtra plus dans « Collection Shiguang ».\n\n';

  @override
  String get event_memory_collection_confirm_delete_owned_item_message_unavailable =>
      'Cela signifie que vous renoncerez à l’objet limité obtenu cette fois, et cette action est irréversible.\n\n';

  @override
  String
      event_memory_collection_confirm_delete_owned_item_message_delete_variant_b(
          Object value1) {
    return 'Voulez-vous vraiment supprimer « $value1 » ?';
  }

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_delete_variant_c =>
          'Objet limité supprimé';

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_not_found_delete =>
          'Cet objet limité est introuvable et a peut-être déjà été supprimé';

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_collection_current_delete =>
          'Cette collection ne peut pas être supprimée pour le moment';

  @override
  String get event_memory_collection_show_preview_message =>
      'Préparation de l’image';

  @override
  String get event_memory_collection_show_preview_message_failed_load =>
      'Échec du chargement de l’image';

  @override
  String get event_memory_collection_save_to_gallery_message_save_current =>
      'La version web ne permet pas actuellement d’enregistrer directement dans la galerie du téléphone';

  @override
  String get event_memory_collection_save_to_gallery_message_save_memory =>
      'L’autorisation d’accès à la galerie est nécessaire pour enregistrer ce souvenir';

  @override
  String get event_memory_collection_save_to_gallery_message_memory =>
      'L’image du souvenir n’est pas encore prête. Réessayez.';

  @override
  String get event_memory_collection_save_to_gallery_message_failed_memory =>
      'Échec de la génération de l’image du souvenir';

  @override
  String get event_memory_collection_save_to_gallery_message_save =>
      'Enregistré dans la galerie du téléphone ♡';

  @override
  String get event_memory_collection_save_to_gallery_message_save_confirm_failed =>
      'Échec de l’enregistrement. Vérifiez l’autorisation d’accès à la galerie puis réessayez.';

  @override
  String
      get event_memory_collection_delete_collection_title_collection_cancel =>
          'Retirer de la collection ?';

  @override
  String get event_memory_collection_delete_collection_message_collection_cancel_memory =>
      'Après retrait, ce souvenir n’apparaîtra plus dans « Collection Shiguang ».\n\nVoulez-vous vraiment le retirer ?';

  @override
  String
      get event_memory_collection_delete_collection_message_try_again_later_collection_cancel_failed =>
          'Échec du retrait de la collection. Réessayez plus tard.';

  @override
  String get event_memory_collection_message_collection_memory =>
      'Collection de souvenirs';

  @override
  String get event_memory_collection_label_play => 'Rejouer';

  @override
  String get event_memory_collection_label_save => 'Enregistrement…';

  @override
  String get event_memory_collection_label_save_variant_b =>
      'Enregistrer dans la galerie';

  @override
  String get event_memory_collection_collected_card_message_limited_memory =>
      'Lianlian Shiguang・Souvenir limité';

  @override
  String get event_memory_collection_create_state_message_end_story =>
      'Certains instants\nne disparaissent pas simplement parce que l’histoire se termine.';

  @override
  String get event_memory_collection_text_collection =>
      'Ce souvenir sauvegardé ne contient aucune Scene rejouable';

  @override
  String get event_memory_collection_message => 'Passer';

  @override
  String get event_memory_collection_message_end => 'Touchez pour terminer';

  @override
  String get event_memory_collection_message_continue =>
      'Touchez pour continuer';

  @override
  String get event_memory_collection_message_variant_b =>
      'Touchez pour afficher le texte complet';

  @override
  String get event_memory_collection_collected_label_collection =>
      'Ajouté à l’instant';

  @override
  String get event_memory_collection_collected_item_label_collection_date =>
      'Date de collection non enregistrée';

  @override
  String event_memory_collection_collected_item_label_collection(
      Object day, Object month, Object value1) {
    return 'Ajouté le $value1/$month/$day';
  }

  @override
  String get event_memory_text_not_found_event =>
      'Données de l’événement introuvables';

  @override
  String get event_memory_message_limited_memory_failed_load =>
      'Échec du chargement des souvenirs limités';

  @override
  String get event_memory_as_map_label_unlocked => 'Débloqué';

  @override
  String event_memory_as_map_label_unlock(Object currencyIcon,
      Object currencyName, Object currentValue, Object requiredValue) {
    return 'Cumulez $currencyIcon $requiredValue $currencyName pour débloquer ($currentValue / $requiredValue)';
  }

  @override
  String get event_memory_as_map_label_unlock_task_event_complete =>
      'Se débloque après avoir terminé la tâche d’événement indiquée';

  @override
  String get event_memory_as_map_label_redeem_unlock_event =>
      'Se débloque après avoir échangé l’objet d’événement indiqué';

  @override
  String get event_memory_as_map_label_unlock_variant_b =>
      'Pas encore débloqué';

  @override
  String get event_memory_hero_message =>
      'Gardez dans cette saison un instant qui n’appartient qu’à vous deux.';

  @override
  String event_memory_hero_message_limited_memory(
      Object totalCount, Object unlockedCount) {
    return 'Souvenirs limités  $unlockedCount / $totalCount';
  }

  @override
  String get event_memory_status_label_unlocked => 'Débloqué・Non vu';

  @override
  String get event_memory_status_label => 'Vu';

  @override
  String get event_memory_status_label_collection => 'Collectionné';

  @override
  String get event_memory_footer_label_memory_start =>
      'Vous pouvez commencer ce souvenir';

  @override
  String get event_memory_footer_label => 'Vous pouvez le revoir';

  @override
  String get event_memory_footer_label_collection =>
      'Enregistré dans Collection Shiguang';

  @override
  String get event_memory_empty_message_limited_memory_event_public =>
      'Aucun souvenir limité n’a encore été publié pour cet événement';

  @override
  String get event_memory_performance_finish_message_memory =>
      'Ce souvenir a été conservé.';

  @override
  String get event_memory_performance_finish_message_save_collection =>
      'Les collections restent dans le jeu. L’autorisation d’accès à la galerie n’est demandée que lors de l’enregistrement sur le téléphone.';

  @override
  String get event_memory_performance_finish_message => 'Traitement…';

  @override
  String get event_memory_performance_finish_message_collection_memory =>
      'Collectionner ce souvenir';

  @override
  String get event_memory_performance_confirm_uncollect_memory_message_collection_cancel_memory_again_remove =>
      'Après retrait, ce souvenir sera supprimé de « Collection Shiguang ». Vous pourrez toujours le revoir et le collectionner à nouveau plus tard.';

  @override
  String
      get event_memory_performance_uncollect_memory_message_collection_login =>
          'Veuillez vous connecter avant de gérer les collections';

  @override
  String
      get event_memory_performance_collect_memory_message_collection_login_memory =>
          'Veuillez vous connecter avant de collectionner ce souvenir';

  @override
  String
      get event_memory_performance_collect_memory_message_collection_memory =>
          'Souvenir collectionné ♡';

  @override
  String
      get event_memory_performance_collect_memory_message_try_again_later_collection_failed =>
          'Échec de l’ajout à la collection. Réessayez plus tard.';

  @override
  String get event_memory_performance_text_panel_message_complete =>
      'Touchez pour terminer';

  @override
  String get event_memory_performance_build_performance_message => 'Passer';

  @override
  String get event_memory_performance_text_play =>
      'Aucune Scene disponible à lire';

  @override
  String get event_memory_profile_change_profile_message_profile =>
      'Changer de profil Shiguang';

  @override
  String get event_memory_profile_message_profile_confirm =>
      'Confirmer le profil Shiguang';

  @override
  String get event_memory_profile_center_text_profile_not_found =>
      'Aucun profil Shiguang utilisable trouvé';

  @override
  String get event_memory_profile_center_message_memory =>
      'Qui serez-vous dans ce souvenir ?';

  @override
  String get event_memory_profile_center_message_profile_character_start =>
      'Le profil Shiguang utilisé le plus récemment avec ce personnage a été sélectionné en priorité. Vous pouvez le changer avant de commencer.';

  @override
  String event_memory_profile_center_message(Object value1) {
    return 'En tant que « $value1 » avec';
  }

  @override
  String event_memory_profile_center_message_memory_variant_b(Object value1) {
    return '« $value1 » dans ce souvenir';
  }

  @override
  String get event_memory_profile_center_label_memory_start =>
      'Commencer le souvenir';

  @override
  String get event_message_failed_load =>
      'Échec du chargement des données de l’événement';

  @override
  String get event_message_not_found => 'Événement introuvable';

  @override
  String get event_remaining_label => 'Événement en cours';

  @override
  String event_remaining_label_days(Object value1) {
    return 'Plus que $value1 jours';
  }

  @override
  String event_remaining_label_hours(Object value1) {
    return 'Plus que $value1 heures';
  }

  @override
  String get event_remaining_label_end => 'Bientôt terminé';

  @override
  String get event_balance_pill_tooltip_back => 'Retour';

  @override
  String event_claim_task_message_claim_current(
      Object currency, Object reward, Object value1, Object value2) {
    return 'Vous avez reçu $value1 $reward $value2. Vous avez maintenant $currency';
  }

  @override
  String get event_claim_task_message_reward_claim => 'Récompense récupérée';

  @override
  String get event_claim_task_message_claim_failed =>
      'Échec de la récupération';

  @override
  String get event_claim_task_message_task_claim =>
      'Cette tâche a déjà été récupérée';

  @override
  String get event_claim_task_message_incomplete_task =>
      'La tâche n’est pas encore terminée';

  @override
  String get event_task_list_label_task_load => 'Chargement des tâches…';

  @override
  String get event_task_list_label_task_current =>
      'Aucune tâche pour le moment';

  @override
  String get event_task_list_label_task_login_progress =>
      'Connectez-vous pour voir la progression des tâches de l’événement';

  @override
  String get event_milestone_progress_label_reward_load =>
      'Chargement des récompenses cumulées…';

  @override
  String get event_milestone_progress_label_reward_current =>
      'Aucune récompense cumulée pour le moment';

  @override
  String event_build_with_total_message_current(Object totalEarned) {
    return 'Actuel  $totalEarned';
  }

  @override
  String get event_progress_ref_message_redeem_confirm => 'Confirmer l’échange';

  @override
  String event_progress_ref_message_redeem_flowers(
      Object itemName, Object price, Object rewardAmount, Object value1) {
    return 'Utiliser $value1 $price pour échanger « $itemName » ?\n\nAprès l’échange, vous recevrez $rewardAmount Fleurs.';
  }

  @override
  String event_progress_ref_message_redeem(
      Object itemName, Object price, Object value1) {
    return 'Utiliser $value1 $price pour échanger « $itemName » ?';
  }

  @override
  String event_progress_ref_message_redeem_success_flowers(
      Object returnedReward) {
    return 'Échange réussi ! Vous avez reçu $returnedReward Fleurs';
  }

  @override
  String event_progress_ref_message_event_collection_redeem_success_add(
      Object itemName) {
    return 'Échange réussi ! « $itemName » a été ajouté à la collection de l’événement';
  }

  @override
  String get event_progress_ref_message_redeem_failed => 'Échec de l’échange';

  @override
  String get event_progress_ref_message_redeem_variant_b =>
      'Cet objet a déjà été échangé';

  @override
  String get event_progress_ref_message_insufficient => 'Monnaie insuffisante';

  @override
  String event_progress_ref_message_insufficient_variant_b(Object value1) {
    return 'Pas assez de $value1';
  }

  @override
  String get event_progress_ref_message_redeem_variant_c => 'Échanger';

  @override
  String get event_progress_ref_message_redeem_variant_d => 'Échangé';

  @override
  String event_message_redeem_flowers(Object rewardAmount) {
    return 'Après l’échange, vous recevrez $rewardAmount Fleurs';
  }

  @override
  String event_message_redeem(Object redeemedCount) {
    return 'Échangé $redeemedCount fois';
  }

  @override
  String get event_message_event_shop_login =>
      'Connectez-vous pour utiliser la boutique d’événement';

  @override
  String get event_message_redeem_current =>
      'Aucun objet disponible à l’échange pour le moment';

  @override
  String event_shop_item_card_message_flowers(Object rewardAmount) {
    return 'Recevez $rewardAmount Fleurs';
  }

  @override
  String get event_message_insufficient => 'Insuffisant';

  @override
  String get notification_message_player => 'Image jointe par le joueur';

  @override
  String notification_message_qixi_letter(Object value1) {
    return 'Lettre de Qixi de $value1';
  }

  @override
  String recommendation_remaining_label_days(Object value1) {
    return 'Plus que $value1 jours';
  }

  @override
  String recommendation_remaining_label_hours(Object value1) {
    return 'Plus que $value1 heures';
  }

  @override
  String get settings_subtitle_character_days =>
      'Laissez votre personnage préféré vous accompagner chaque jour';

  @override
  String moment_notification_comment_on_character_post(
      Object authorName, Object commentText, Object senderNickname) {
    return '$senderNickname a laissé un commentaire pour $authorName : « $commentText »';
  }

  @override
  String get inbox_content_text_message_customer_service_message_send =>
      'Messages envoyés au support client';

  @override
  String get character_edit_relationship_none_label => 'Aucun';

  @override
  String get auth_cancel_account_deletion_failed =>
      'Échec de l’annulation de la suppression du compte. Réessayez plus tard.';

  @override
  String get auth_delete_account_failed => 'Échec de la suppression du compte';

  @override
  String get auth_request_account_deletion_failed =>
      'Échec de la demande de suppression du compte. Réessayez plus tard.';

  @override
  String get theme_font_shiguang_serif => 'Shiguang Serif';

  @override
  String get theme_font_clean_sans => 'Sans Clair';

  @override
  String get theme_font_system => 'Police système';

  @override
  String get theme_font_shiguang_serif_description =>
      'Douce et littéraire, idéale pour une lecture immersive';

  @override
  String get theme_font_clean_sans_description =>
      'Claire et nette, confortable pour les longues sessions de lecture';

  @override
  String get theme_font_system_description =>
      'Utiliser la police système par défaut de l’appareil';

  @override
  String get font_selection_serif_name => 'Noto Serif TC';

  @override
  String get font_selection_sans_name => 'Noto Sans TC';

  @override
  String get font_selection_system_name => 'Police système';

  @override
  String get font_selection_serif_description =>
      'Police à empattements élégante pour une lecture immersive.';

  @override
  String get font_selection_sans_description =>
      'Police sans empattements claire et douce.';

  @override
  String get font_selection_system_description =>
      'Utiliser la police par défaut de votre appareil.';

  @override
  String get font_selection_preview_sentence =>
      'Écrivez un nouveau chapitre de votre histoire avec l’être aimé.';

  @override
  String get avatar_frame_error_generic => 'Erreur';

  @override
  String get avatar_frame_sign_in_required => 'Veuillez vous connecter';

  @override
  String get avatar_frame_default_name => 'Cadre d’avatar événementiel';

  @override
  String get background_exclusive_photos_tab => 'Photos exclusives';

  @override
  String get background_world_sign_in_chat =>
      'Connectez-vous et rejoignez une discussion de monde';

  @override
  String get background_world_photo_load_error => 'Erreur';

  @override
  String get background_world_no_photos => 'Aucune photo de monde disponible';

  @override
  String get background_world_cover => 'Couverture du monde';

  @override
  String get background_world_cover_confirm =>
      'Utiliser la couverture du monde comme fond de cette discussion ?';

  @override
  String get background_world_default_limited => 'Arrière-plan limité';

  @override
  String get background_world_default_character => 'Personnage';

  @override
  String get background_world_no_character_photos =>
      'Aucune photo de personnage disponible';

  @override
  String background_world_unlock_required(int count) {
    return 'Nécessite $count points d’affinité pour débloquer';
  }

  @override
  String background_world_character_confirm(String name) {
    return 'Utiliser la photo de « $name » comme fond de discussion du monde ?';
  }

  @override
  String background_world_affection_count(int count) {
    return '$count points d’affinité';
  }

  @override
  String get reply_selection => 'Options de réponse';

  @override
  String get chat_home_character_tab => 'Discussions avec les personnages';

  @override
  String get chat_home_world_tab => 'Mondes ouverts';

  @override
  String get chat_home_world_error_generic => 'Erreur';

  @override
  String get chat_home_world_pinned => 'Discussion du monde épinglée';

  @override
  String get chat_home_world_deleted =>
      'Discussion du monde et historique supprimés';

  @override
  String get chat_home_world_action_done => 'Terminé';

  @override
  String get chat_home_world_rename_title => 'Nommez ce souvenir';

  @override
  String chat_home_world_delete_confirm(String name) {
    return 'Supprimer l’historique de discussion de « $name » ?\n\nLes conversations, résumés, relations et notes seront définitivement supprimés. Cette action est irréversible. Le monde publié par son créateur restera disponible.';
  }

  @override
  String get chat_home_world_empty_title =>
      'Aucune discussion dans les mondes ouverts';

  @override
  String get chat_home_world_empty_desc =>
      'Explorez un monde ouvert pour voir vos discussions ici.';

  @override
  String get chat_home_world_unnamed => 'Monde sans nom';

  @override
  String get chat_home_world_private_test => 'Test privé';

  @override
  String get chat_home_world_no_messages => 'Aucun message pour le moment';

  @override
  String get expand_features => 'Afficher plus de fonctionnalités';

  @override
  String get chat_sticker_all => 'Tout';

  @override
  String get chat_mode_short_daily => 'Quotidien';

  @override
  String get chat_mode_short_story => 'Histoire';

  @override
  String get chat_mode_short_immersive => 'Immersif';

  @override
  String get chat_mode_short_resonance => 'Résonance';

  @override
  String get chat_mode_short_gemini => 'Discussion';

  @override
  String get chat_theater_tool => 'Théâtre';

  @override
  String chat_regenerate_insufficient_flowers(int cost) {
    return 'Fleurs insuffisantes. Régénérer coûte $cost fleurs.';
  }

  @override
  String get chat_regenerate_paid_title => 'Régénération payante';

  @override
  String chat_regenerate_paid_confirm(int cost) {
    return 'Vous avez épuisé vos régénérations gratuites du jour. Cette régénération coûtera $cost fleurs dans le mode actuel. Continuer ?';
  }

  @override
  String get chat_generic_error => 'Erreur';

  @override
  String get chat_regenerate_confirm => 'Confirmer';

  @override
  String get comment_add_photo => 'Ajouter une photo';

  @override
  String get comment_error_generic => 'Erreur';

  @override
  String creator_profile_report_reason_prompt(String creatorName) {
    return 'Choisissez un motif pour signaler « $creatorName » :';
  }

  @override
  String get creator_profile_open_worlds => 'Mondes ouverts';

  @override
  String get creator_profile_generic_error => 'Erreur';

  @override
  String get creator_profile_refresh => 'Actualiser';

  @override
  String get creator_profile_no_open_worlds =>
      'Ce créateur n’a pas encore publié de monde ouvert.';

  @override
  String get creator_profile_unnamed_world => 'Monde sans nom';

  @override
  String get creator_program_required_fields =>
      'Veuillez indiquer votre orientation créative et le motif de votre candidature.';

  @override
  String get creator_program_submitted =>
      'Candidature envoyée. L’examen prend environ 1 à 3 jours.';

  @override
  String get creator_program_error => 'Erreur';

  @override
  String get creator_program_login_required =>
      'Connectez-vous avant de postuler au programme des créateurs.';

  @override
  String get creator_program_title => 'Programme des créateurs';

  @override
  String get creator_program_headline =>
      'Faites découvrir vos créations à davantage de personnes';

  @override
  String get creator_program_intro =>
      'Si vous publiez des créations, vous pouvez rejoindre le programme des créateurs de 《戀戀拾光》. Les candidatures sont examinées sous 1 à 3 jours.';

  @override
  String get creator_program_benefits_title => 'Avantages du programme';

  @override
  String get creator_program_benefit_dashboard =>
      'Tableau de bord : consultez vos abonnés, personnages publics, mentions J’aime et nouveaux abonnés du mois.';

  @override
  String get creator_program_benefit_fans =>
      'Communauté : envoyez des lettres, gérez vos abonnés et offrez des récompenses avec vos fleurs.';

  @override
  String get creator_program_benefit_exposure =>
      'Mise en avant officielle : vos nouveaux personnages peuvent apparaître sur Instagram et dans les recommandations du jeu.';

  @override
  String get creator_program_benefit_monthly =>
      'Récompense mensuelle : publiez au moins 3 nouveaux personnages dans le mois et recevez 520 fleurs le mois suivant.';

  @override
  String get creator_program_benefit_merch =>
      'Produits dérivés : si vos personnages participent à un projet officiel de produits ou coffrets cadeaux, une rémunération peut être prévue selon le projet.';

  @override
  String creator_program_last_review_note(String reason) {
    return 'Remarques de l’examen précédent : $reason';
  }

  @override
  String get creator_program_apply_heading => 'Rejoindre le programme';

  @override
  String get creator_program_direction_label => 'Orientation créative';

  @override
  String get creator_program_direction_hint =>
      'Ex. : romance moderne, historique, fantasy, BL, GL…';

  @override
  String get creator_program_reason_label =>
      'Pourquoi souhaitez-vous nous rejoindre ?';

  @override
  String get creator_program_reason_hint =>
      'Expliquez-nous comment vous souhaitez développer vos personnages et échanger avec vos fans.';

  @override
  String get creator_program_social_label =>
      'Lien de réseau social (facultatif)';

  @override
  String get creator_program_social_hint =>
      'Instagram, Threads, site personnel, etc.';

  @override
  String get creator_program_submit => 'Envoyer la candidature';

  @override
  String get creator_program_public_character_note =>
      'Avant l’envoi, le système vérifiera que votre compte possède au moins un personnage public.';

  @override
  String get creator_program_status_pending => 'Candidature en cours d’examen';

  @override
  String get creator_program_status_pending_desc =>
      'Votre candidature a été reçue. L’examen prend 1 à 3 jours. Nous vous informerons dans la messagerie du jeu.';

  @override
  String get creator_program_status_approved =>
      'Statut de créateur approuvé 🎉';

  @override
  String get creator_program_status_approved_desc =>
      'Bienvenue dans le programme des créateurs de 《戀戀拾光》 ! Le tableau de bord, la gestion des abonnés et les bannières seront liés à ce statut dans les prochaines fonctionnalités.';

  @override
  String get creator_program_status_suspended => 'Statut de créateur suspendu';

  @override
  String get creator_program_status_suspended_desc =>
      'Les fonctionnalités réservées aux créateurs sont temporairement indisponibles. Consultez la notification officielle dans la messagerie du jeu.';

  @override
  String get creator_program_status_revoked => 'Statut de créateur révoqué';

  @override
  String get creator_program_status_revoked_desc =>
      'Les fonctionnalités réservées aux créateurs ne sont plus disponibles. Pour toute question, contactez l’assistance.';

  @override
  String get creator_program_status_title => 'Statut de créateur';

  @override
  String creator_program_current_status(String status) {
    return 'Statut actuel : $status';
  }

  @override
  String creator_program_official_note(String reason) {
    return 'Remarque officielle : $reason';
  }

  @override
  String get creator_dashboard_error1 => 'Erreur';

  @override
  String get creator_dashboard_access_title1 => 'Tableau de bord des créateurs';

  @override
  String get creator_dashboard_status_notice_title1 =>
      'Creator Dashboard Access Notice';

  @override
  String get creator_dashboard_apply_title1 =>
      'Demander l’accès au tableau de bord';

  @override
  String get creator_dashboard_access_subtitle1 =>
      'Statistiques des personnages · Abonnés gagnés et perdus · Gestion des abonnés';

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
      'Monthly creation reward: Publish 3 distinct new characters this month to claim 300 Flowers once.';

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
  String get creator_dashboard_my_characters1 => 'Mes personnages';

  @override
  String get creator_dashboard_my_worlds1 => 'Mes mondes ouverts';

  @override
  String get creator_dashboard_create_world1 => 'Créer un monde ouvert';

  @override
  String get creator_dashboard_public_worlds1 => 'Mondes publiés';

  @override
  String get creator_dashboard_public_worlds_hint1 =>
      'Other players can explore';

  @override
  String get creator_dashboard_private_worlds1 => 'Mondes privés';

  @override
  String get creator_dashboard_private_worlds_hint1 =>
      'Only you can view and edit';

  @override
  String get creator_dashboard_world_drafts1 => 'Brouillons de mondes';

  @override
  String get creator_dashboard_world_drafts_hint1 => 'Worlds not yet finished';

  @override
  String get creator_dashboard_no_drafts1 => 'No drafts yet';

  @override
  String get creator_dashboard_no_worlds1 => 'No worlds yet';

  @override
  String get creator_dashboard_unnamed_world1 => 'Monde sans titre';

  @override
  String get creator_dashboard_delete_world_draft1 => 'Delete world draft';

  @override
  String get creator_dashboard_private_test1 => 'Essai privé';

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
  String get creator_dashboard_confirm_send1 => 'Confirmer l’envoi';

  @override
  String get creator_dashboard_form_heading1 =>
      'Apply for the Lianlian Shiguang Creator Dashboard';

  @override
  String get creator_dashboard_form_description1 =>
      'Tell us about your creative direction and how you plan to use character analytics and follower management. This is not a partnership contract.';

  @override
  String get creator_dashboard_direction_label1 => 'Orientation créative';

  @override
  String get creator_dashboard_direction_hint1 =>
      'Ex. : romance moderne, historique, fantasy, BL, GL…';

  @override
  String get creator_dashboard_reason_label1 => 'Motif de la demande d’accès';

  @override
  String get creator_dashboard_reason_hint1 =>
      'Share your experience and which dashboard features you need';

  @override
  String get creator_dashboard_sending1 => 'Envoi en cours…';

  @override
  String get creator_dashboard_submit1 => 'Demander l’accès au tableau de bord';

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
  String get creator_support_page_title1 => 'Centre d’assistance';

  @override
  String get creator_support_new_report1 => 'Nouvelle demande';

  @override
  String get creator_support_error1 => 'Erreur';

  @override
  String get creator_support_no_cases1 => 'Aucune demande pour le moment';

  @override
  String get creator_support_unread1 => 'Non lu';

  @override
  String get creator_support_load_more1 => 'Charger plus';

  @override
  String get creator_support_category_label1 => 'Catégorie';

  @override
  String get creator_support_character_optional1 =>
      'Personnage concerné (facultatif)';

  @override
  String get creator_support_no_character1 => 'Aucun personnage';

  @override
  String get creator_support_report_title1 => 'Objet de la demande';

  @override
  String get creator_support_report_description1 => 'Description du problème';

  @override
  String creator_support_select_images1(int count) {
    return 'Choisir des captures ($count/3, moins de 2 Mo chacune)';
  }

  @override
  String get creator_support_images_private1 =>
      'Seuls le créateur et l’équipe officielle peuvent voir ces captures.';

  @override
  String get creator_support_submitting1 => 'Envoi en cours…';

  @override
  String get creator_support_submit1 => 'Confirmer l’envoi';

  @override
  String get creator_support_image_too_large1 =>
      'L’image dépasse 2 Mo. Choisissez-en une autre.';

  @override
  String get creator_support_fill_title_description1 =>
      'Saisissez un titre et une description.';

  @override
  String get creator_support_case_sent1 => 'Demande envoyée';

  @override
  String creator_support_case_sent_partial1(int count) {
    return 'Demande envoyée, mais $count captures n’ont pas pu être téléversées';
  }

  @override
  String get creator_support_detail_title1 => 'Détails de la demande';

  @override
  String get creator_support_image_max1 =>
      'Chaque capture doit faire moins de 2 Mo';

  @override
  String get creator_support_jpg_png_only1 => 'JPG / PNG uniquement';

  @override
  String get creator_support_reply_sent1 => 'Réponse envoyée';

  @override
  String creator_support_reply_sent_partial1(int count) {
    return 'Texte envoyé, mais $count images n’ont pas pu être téléversées';
  }

  @override
  String get creator_support_empty_content1 =>
      'Le contenu ne peut pas être vide';

  @override
  String get creator_support_recall_message1 => 'Rappeler le message';

  @override
  String get creator_support_delete_message1 => 'Supprimer le message';

  @override
  String get creator_support_recall_warning1 =>
      'Les deux parties verront « Ce message a été rappelé » et les pièces jointes seront indisponibles.';

  @override
  String get creator_support_delete_warning1 =>
      'Masquer uniquement de votre côté ; l’autre personne conserve le message.';

  @override
  String get creator_support_cancel1 => 'Annuler';

  @override
  String get creator_support_confirm1 => 'Confirmer';

  @override
  String get creator_support_operation_success1 => 'Opération réussie';

  @override
  String get creator_support_edit_message1 => 'Modifier le message';

  @override
  String creator_support_recall_remaining1(int seconds) {
    return 'Rappeler ($seconds s restantes)';
  }

  @override
  String get creator_support_recall_expired1 => 'Rappeler (plus de 60 s)';

  @override
  String get creator_support_case_updated1 => 'Demande mise à jour';

  @override
  String get creator_support_loading1 => 'Chargement…';

  @override
  String creator_support_creator_uid1(String uid) {
    return 'UID du créateur : $uid';
  }

  @override
  String get creator_support_internal_note1 =>
      'Notes internes (invisibles au créateur)';

  @override
  String get creator_support_save_internal_note1 =>
      'Enregistrer les notes internes';

  @override
  String get creator_support_case_images1 => 'Captures de la demande';

  @override
  String get creator_support_official1 =>
      'Équipe officielle de Lianlian Shiguang';

  @override
  String get creator_support_creator1 => 'Créateur';

  @override
  String get creator_support_recalled1 => 'Ce message a été rappelé';

  @override
  String get creator_support_edited1 => 'Modifié';

  @override
  String get creator_support_reply_hint1 => 'Saisir une réponse…';

  @override
  String get creator_support_attach_image1 => 'Joindre des captures (3 max.)';

  @override
  String get creator_support_send1 => 'Envoyer';

  @override
  String get creator_support_admin_title1 =>
      'Gestion des demandes des créateurs';

  @override
  String get creator_support_new_reply1 => 'Nouvelle réponse';

  @override
  String get creator_support_load_more_cases1 => 'Charger plus de demandes';

  @override
  String get creator_support_image_load_error1 =>
      'Impossible de charger la capture';

  @override
  String get creator_support_edit_hint1 => 'Modifier le contenu';

  @override
  String get creator_support_save1 => 'Enregistrer';

  @override
  String get creator_support_status_pending1 => 'En attente';

  @override
  String get creator_support_status_progress1 => 'En cours';

  @override
  String get creator_support_status_waiting1 => 'En attente d’informations';

  @override
  String get creator_support_status_resolved1 => 'Résolu';

  @override
  String get creator_support_cat_character1 => 'Gestion des personnages';

  @override
  String get creator_support_cat_ai1 => 'Problème d’interaction avec l’IA';

  @override
  String get creator_support_cat_dashboard1 => 'Tableau de bord créateur';

  @override
  String get creator_support_cat_cooperation1 => 'Collaborations et avantages';

  @override
  String get creator_support_cat_other1 => 'Autre problème';

  @override
  String get desktop_widget_size_small1 => 'Petit';

  @override
  String get desktop_widget_size_medium1 => 'Moyen';

  @override
  String get desktop_widget_size_large1 => 'Grand';

  @override
  String get desktop_widget_cancel1 => 'Annuler';

  @override
  String get desktop_widget_delete1 => 'Supprimer';

  @override
  String desktop_widget_days_remaining1(int days) {
    return 'Encore $days jours';
  }

  @override
  String get desktop_widget_days_today1 => 'C’est aujourd’hui';

  @override
  String desktop_widget_days_elapsed1(int days) {
    return 'Il y a $days jours';
  }

  @override
  String get desktop_widget_daily_quote1 => 'Citation du jour';

  @override
  String get desktop_widget_update_daily1 => 'Actualiser une fois par jour';

  @override
  String get desktop_widget_character_birthday1 => 'Anniversaire du personnage';

  @override
  String get desktop_widget_change1 => 'Modifier';

  @override
  String get desktop_widget_mood1 => 'Humeur';

  @override
  String get desktop_widget_current_state1 => 'État actuel';

  @override
  String get desktop_widget_location1 => 'Lieu';

  @override
  String get desktop_widget_relationship1 => 'Relation';

  @override
  String get desktop_widget_outfit1 => 'Tenue';

  @override
  String get desktop_widget_weather1 => 'Météo';

  @override
  String get desktop_widget_thought1 => 'Pensées';

  @override
  String get desktop_widget_action1 => 'Actions';

  @override
  String get desktop_widget_affinity1 => 'Affection';

  @override
  String get desktop_widget_character_status1 => 'État du personnage';

  @override
  String get desktop_widget_no_posts1 => 'Aucune publication du personnage';

  @override
  String get desktop_widget_crop_position1 =>
      'Ajuster la position du personnage';

  @override
  String get desktop_widget_crop_action1 =>
      'Zoomer / faire glisser pour cadrer';

  @override
  String get desktop_widget_crop_hint1 =>
      'Utilisez deux doigts pour zoomer et un pour déplacer sans faire défiler la page.';

  @override
  String get desktop_widget_crop_title1 => 'Ajuster le cadrage du personnage';

  @override
  String get desktop_widget_reset1 => 'Réinitialiser';

  @override
  String get desktop_widget_crop_instructions1 =>
      'Glissez avec un doigt pour déplacer et pincez avec deux pour redimensionner. Le cadre montre la zone visible du widget.';

  @override
  String desktop_widget_crop_position_scale1(int x, int y, String scale) {
    return 'Position : $x% / $y% · Zoom : $scale×';
  }

  @override
  String get desktop_widget_apply1 => 'Appliquer';

  @override
  String get desktop_widget_just_posted1 => 'Vient de publier';

  @override
  String get desktop_widget_important_day1 => 'Jour important';

  @override
  String get desktop_widget_no_date1 => 'Aucune date sélectionnée';

  @override
  String get desktop_widget_first_met1 => 'Notre rencontre';

  @override
  String get desktop_widget_error1 => 'Erreur';

  @override
  String get event_memory_select_character_title1 => 'Choisir un personnage';

  @override
  String get event_memory_my_characters1 => 'Mes personnages';

  @override
  String get event_memory_friend_characters1 => 'Personnages amis';

  @override
  String get event_memory_friend_badge1 => 'Ami';

  @override
  String get event_memory_unnamed_character1 => 'Personnage sans nom';

  @override
  String get event_memory_generic_error1 => 'Erreur';

  @override
  String get memory_collection_title1 => 'Collection de souvenirs';

  @override
  String get memory_collection_avatar_frames1 => 'Cadres d’avatar';

  @override
  String get memory_collection_stickers1 => 'Autocollants';

  @override
  String get memory_collection_memories1 => 'Souvenirs';

  @override
  String get memory_collection_try_again1 => 'Veuillez réessayer plus tard.';

  @override
  String get memory_collection_error1 => 'Erreur';

  @override
  String get memory_collection_chat_background1 => 'Fonds de discussion';

  @override
  String get memory_collection_got_it1 => 'Compris';

  @override
  String get memory_collection_not_now1 => 'Pas maintenant';

  @override
  String get memory_collection_confirm_delete1 => 'Confirmer la suppression';

  @override
  String get memory_collection_close1 => 'Fermer';

  @override
  String get memory_collection_delete1 => 'Supprimer';

  @override
  String get memory_collection_image_preparing1 => 'Préparation de l’image';

  @override
  String get memory_collection_remove_favorite1 => 'Retirer de la collection';

  @override
  String get memory_collection_removed1 => 'Retiré de la collection';

  @override
  String get event_memory_performance_opening1 =>
      'Certains instants demeurent,\nmême après la fin de l’histoire.';

  @override
  String get event_memory_performance_generic_error1 => 'Erreur';

  @override
  String get event_memory_performance_collected1 => 'Enregistré';

  @override
  String get event_memory_performance_saving1 => 'Enregistrement…';

  @override
  String get event_memory_performance_save_gallery1 =>
      'Enregistrer dans la galerie';

  @override
  String get event_memory_performance_done1 => 'Terminé';

  @override
  String get event_memory_performance_uncollect_title1 =>
      'Retirer de la collection ?';

  @override
  String get event_memory_performance_not_now1 => 'Pas maintenant';

  @override
  String get event_memory_performance_uncollect1 => 'Retirer de la collection';

  @override
  String get event_memory_performance_uncollected1 => 'Retiré de la collection';

  @override
  String get event_memory_performance_login_to_collect1 =>
      'Connectez-vous pour conserver ce souvenir';

  @override
  String get event_memory_performance_web_gallery_unsupported1 =>
      'La version Web ne permet pas l’enregistrement direct dans la galerie du téléphone';

  @override
  String get event_memory_performance_gallery_permission1 =>
      'L’accès aux photos est nécessaire';

  @override
  String get event_memory_performance_image_not_ready1 =>
      'L’image du souvenir n’est pas prête. Réessayez';

  @override
  String get event_memory_performance_gallery_saved1 =>
      'Enregistré dans la galerie';

  @override
  String get event_memory_performance_skip1 => 'Passer';

  @override
  String get event_memory_performance_memory_label1 => 'Souvenir';

  @override
  String get event_memory_performance_tap_continue1 => 'Touchez pour continuer';

  @override
  String get event_memory_performance_tap_show_full1 =>
      'Touchez pour afficher tout le texte';

  @override
  String get event_memory_performance_brand_limited_memory1 =>
      'Lianlian Shiguang · Souvenir limité';

  @override
  String get event_ended1 => 'Événement terminé';

  @override
  String get event_default_name1 => 'Événement à durée limitée';

  @override
  String get event_default_subtitle1 =>
      'Créez de beaux souvenirs avec lui cette saison.';

  @override
  String get event_currency_default1 => 'Monnaie de l’événement';

  @override
  String get event_tasks_today1 => 'Missions du jour';

  @override
  String event_tasks_subtitle1(String currency) {
    return 'Terminez des missions, collectez $currency et débloquez du contenu exclusif.';
  }

  @override
  String get event_milestones_title1 => 'Progression cumulée';

  @override
  String event_milestones_subtitle1(String currency) {
    return 'Cumulez des $currency pour obtenir des récompenses exclusives.';
  }

  @override
  String get event_memory_title1 => 'Souvenirs exclusifs';

  @override
  String get event_memory_subtitle1 =>
      'Gardez un souvenir unique de cet événement.';

  @override
  String get event_shop_title1 => 'Boutique de l’événement';

  @override
  String event_shop_subtitle1(String currency) {
    return 'Échangez des $currency contre des récompenses exclusives.';
  }

  @override
  String get event_info_title1 => 'Détails de l’événement';

  @override
  String get event_info_default1 =>
      'Terminez les missions prévues pour gagner la monnaie de l’événement.\nLes récompenses échangées seront créditées selon les règles.\nLa monnaie restante sera traitée selon les règles après la fin.';

  @override
  String get event_generic_error1 => 'Erreur';

  @override
  String get event_task_default1 => 'Mission de l’événement';

  @override
  String get event_claimed1 => 'Récupéré';

  @override
  String get event_claim1 => 'Récupérer';

  @override
  String get event_in_progress1 => 'En cours';

  @override
  String get event_reward_default1 => 'Récompense exclusive';

  @override
  String get event_product_default1 => 'Article de l’événement';

  @override
  String get event_cancel1 => 'Annuler';

  @override
  String get event_confirm_exchange1 => 'Confirmer l’échange';

  @override
  String get event_limited_product1 => 'Article exclusif';

  @override
  String event_insufficient_currency1(String currency) {
    return 'Pas assez de $currency';
  }

  @override
  String get event_close1 => 'Fermer';

  @override
  String event_redeemed_count_limit1(int count, int max) {
    return 'Échangé $count / $max fois';
  }

  @override
  String event_redeemed_count1(int count) {
    return 'Échangé $count fois';
  }

  @override
  String get event_redeemed1 => 'Échangé';

  @override
  String get event_exchange1 => 'Échanger';

  @override
  String get login_account_deletion_started1 =>
      'Suppression du compte en cours';

  @override
  String get login_account_deletion_expired_description1 =>
      'Le délai de trois jours pour annuler la suppression a expiré. Ce compte ne peut plus être restauré. Contactez l’assistance si vous avez besoin d’aide.';

  @override
  String get login_account_deletion_confirm1 => 'OK';

  @override
  String get event_memory_limited_title1 => 'Souvenir exclusif';

  @override
  String get moment_detail_add_photo1 => 'Ajouter une photo';

  @override
  String get moment_detail_error1 => 'Erreur';

  @override
  String get notification_claim_before_delete1 =>
      'Récupérez les fleurs avant de supprimer le message cadeau';

  @override
  String get notification_error1 => 'Erreur';

  @override
  String get notification_creator_gift_already_claimed1 =>
      'Vous avez déjà récupéré ces fleurs';

  @override
  String notification_creator_gift_claim_success1(Object amount) {
    return 'Vous avez reçu $amount fleurs !';
  }

  @override
  String get notification_creator_gift_title1 => 'Cadeau du créateur';

  @override
  String notification_creator_gift_amount1(Object amount) {
    return '$amount fleurs';
  }

  @override
  String get notification_creator_gift_claimed1 => 'Récupéré';

  @override
  String get notification_creator_gift_claiming1 => 'Récupération…';

  @override
  String get notification_creator_gift_claim_button1 => 'Récupérer les fleurs';

  @override
  String get notification_support_subject1 => 'Objet envoyé par le joueur';

  @override
  String get notification_support_content1 => 'Contenu envoyé par le joueur';

  @override
  String get notification_support_reported1 => 'Contenu signalé';

  @override
  String get notification_support_reply1 => 'Réponse du support';

  @override
  String get notification_share_mail1 => 'Partager le message';

  @override
  String get notification_original_question1 => 'Votre question initiale';

  @override
  String get notification_preferences_chat_title1 =>
      'Discussions avec les personnages';

  @override
  String get notification_preferences_chat_subtitle1 =>
      'Notifications push des réponses des personnages';

  @override
  String get notification_preferences_moments_title1 =>
      'Nouvelles publications';

  @override
  String get notification_preferences_moments_subtitle1 =>
      'Publications des créateurs et personnages suivis';

  @override
  String get notification_preferences_social_title1 => 'Notifications sociales';

  @override
  String get notification_preferences_social_subtitle1 =>
      'J’aime, commentaires, abonnements et interactions avec les personnages';

  @override
  String get notification_preferences_announcements_title1 =>
      'Annonces officielles';

  @override
  String get notification_preferences_announcements_subtitle1 =>
      'Notifications des annonces officielles générales';

  @override
  String get notification_preferences_events_title1 => 'Rappels d’événements';

  @override
  String get notification_preferences_events_subtitle1 =>
      'Alertes à l’approche de la fin des événements';

  @override
  String get notification_preferences_save_failed1 =>
      'Impossible d’enregistrer les préférences de notification. Réessayez plus tard.';

  @override
  String get notification_preferences_page_title1 =>
      'Préférences de notification';

  @override
  String get notification_preferences_login_required1 =>
      'Veuillez vous connecter à votre compte';

  @override
  String get notification_preferences_load_failed1 =>
      'Impossible de charger les préférences de notification. Réessayez plus tard.';

  @override
  String get notification_preferences_footer1 =>
      'Ces réglages sont synchronisés sur tous les appareils associés au même compte joueur. Les autorisations de notification du système doivent être configurées séparément sur chaque appareil. Désactiver les notifications push ne supprime ni la boîte aux lettres du jeu ni les notifications déjà reçues.';

  @override
  String get official_studio_text_0011 =>
      'Guide completed, but the viewed status could not sync and may appear again.';

  @override
  String get official_studio_text_0021 => 'Connectez-vous d’abord';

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
  String get official_studio_text_0101 => 'Gestion des abonnés';

  @override
  String get official_studio_text_0111 => 'View and remove followers';

  @override
  String get official_studio_text_0121 => 'Statistiques créateur';

  @override
  String get official_studio_text_0131 =>
      'Character popularity and total play count';

  @override
  String get official_studio_text_0141 => 'Courrier des fans';

  @override
  String get official_studio_text_0151 => 'Send messages to your followers';

  @override
  String get official_studio_text_0161 => 'Fan Benefits';

  @override
  String get official_studio_text_0171 => 'Gift your own flowers to followers';

  @override
  String get official_studio_text_0181 => 'Récompense créateur mensuelle';

  @override
  String get official_studio_text_0191 =>
      'Publish 3 new characters to claim 300 flowers';

  @override
  String get official_studio_text_0201 => 'Bannière créateur';

  @override
  String get official_studio_text_0211 => 'Set your public creator-page banner';

  @override
  String get official_studio_text_0221 => 'Infos partenariat';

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
  String get official_studio_text_0431 => 'Annuler';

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
  String get official_studio_text_1141 => 'Aller à la boutique';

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
  String get official_studio_text_1281 => 'Rechercher des abonnés';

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
  String get official_studio_text_1731 => 'Ignorer';

  @override
  String get official_studio_text_1741 => 'Précédent';

  @override
  String get official_studio_text_1751 => 'Terminé';

  @override
  String get official_studio_text_1761 => 'Suivant';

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
      'Choisissez vos types de personnages préférés';

  @override
  String get preference_selection_description1 =>
      'Sélectionnez 3 à 5 étiquettes pour recevoir des recommandations adaptées à vos goûts.';

  @override
  String get preference_selection_recommendation_note1 =>
      'Ces préférences servent uniquement à améliorer les recommandations. Vous pourrez toujours explorer les autres personnages.';

  @override
  String get preference_selection_selected1 => 'Sélectionnés';

  @override
  String get preference_selection_start1 => 'Commencer à explorer';

  @override
  String preference_selection_max_error1(int count) {
    return 'Vous pouvez choisir jusqu’à $count étiquettes.';
  }

  @override
  String get preference_selection_save_failed1 =>
      'Impossible d’enregistrer vos préférences. Réessayez plus tard.';

  @override
  String get preference_group_personality1 => 'Personnalité';

  @override
  String get preference_group_relationship_age1 =>
      'Relations et différence d’âge';

  @override
  String get preference_group_story1 => 'Univers de l’histoire';

  @override
  String get preference_tag_gentle1 => 'Doux';

  @override
  String get preference_tag_cold1 => 'Froid et distant';

  @override
  String get preference_tag_scheming1 => 'Calculateur';

  @override
  String get preference_tag_tsundere1 => 'Tsundere';

  @override
  String get preference_tag_loyal1 => 'Dévoué';

  @override
  String get preference_tag_yandere1 => 'Yandere';

  @override
  String get preference_tag_mysterious1 => 'Mystérieux';

  @override
  String get preference_tag_healing1 => 'Réconfortant';

  @override
  String get preference_tag_gap_moe1 => 'Contraste surprenant';

  @override
  String get preference_tag_older1 => 'Plus âgé';

  @override
  String get preference_tag_younger1 => 'Plus jeune';

  @override
  String get preference_tag_ceo1 => 'PDG autoritaire';

  @override
  String get preference_tag_school1 => 'École';

  @override
  String get preference_tag_workplace1 => 'Travail';

  @override
  String get preference_tag_ancient1 => 'Époque historique';

  @override
  String get preference_tag_nonhuman1 => 'Non humain';

  @override
  String get private_label1 => 'Privé';

  @override
  String get profile_page_world_tab1 => 'Mondes ouverts';

  @override
  String get profile_page_login_required1 => 'Connectez-vous d’abord';

  @override
  String get profile_page_world_load_failed1 =>
      'Impossible de charger les mondes. Réessayez plus tard.';

  @override
  String get profile_page_my_worlds1 => 'Mes mondes ouverts';

  @override
  String get profile_page_create_world1 => 'Créer un monde';

  @override
  String get profile_page_worlds_empty1 => 'Aucun monde créé';

  @override
  String get profile_page_worlds_empty_hint1 => 'Créez votre premier monde';

  @override
  String get profile_page_world_untitled1 => 'Monde sans nom';

  @override
  String get profile_page_world_public1 => 'Public';

  @override
  String get profile_page_world_private1 => 'Privé';

  @override
  String profile_page_world_character_count1(int count) {
    return '$count personnages';
  }

  @override
  String get profile_page_world_enter_chat1 => 'Ouvrir le chat';

  @override
  String get profile_page_world_edit1 => 'Modifier';

  @override
  String get profile_page_create_character1 => 'Créer un personnage';

  @override
  String get profile_page_event_frame_default1 => 'Cadre d’avatar événementiel';

  @override
  String get public_worlds_explore_title1 => 'Explorer les mondes publics';

  @override
  String get public_worlds_search_tooltip1 => 'Rechercher des mondes ouverts';

  @override
  String get public_worlds_load_failed1 =>
      'Les mondes publics sont temporairement indisponibles';

  @override
  String get public_worlds_refresh1 => 'Actualiser';

  @override
  String get public_worlds_empty1 =>
      'Les mondes publics sont en préparation. À bientôt !';

  @override
  String get public_worlds_unnamed1 => 'Monde sans nom';

  @override
  String get world_explore_subtitle1 =>
      'Entrez dans différents mondes et découvrez des aventures uniques';

  @override
  String get settings_notification_preferences_title1 =>
      'Préférences de notification';

  @override
  String get settings_notification_preferences_subtitle1 =>
      'Choisissez les notifications à recevoir et synchronisez vos préférences entre appareils';

  @override
  String get settings_admin_section1 => 'Administration';

  @override
  String get settings_admin_dashboard1 => 'Tableau de bord administrateur';

  @override
  String get settings_admin_tools_subtitle1 => 'Outils de gestion internes';

  @override
  String get world_chat_back1 => 'Retour';

  @override
  String get world_chat_mode_tooltip1 =>
      'Mode de réponse (IA et déduction de fleurs non connectées)';

  @override
  String get world_chat_menu1 => 'Menu du monde';

  @override
  String get world_chat_mode_story1 => 'Histoire';

  @override
  String get world_chat_mode_immersive1 => 'Immersion';

  @override
  String get world_chat_mode_resonance1 => 'Résonance';

  @override
  String get world_chat_mode_interaction1 => 'Interaction';

  @override
  String world_chat_mode_cost1(String mode, int cost) {
    return '$mode · $cost fleurs';
  }

  @override
  String world_memo_read_failed1(String error) {
    return 'Impossible de charger les notes : $error';
  }

  @override
  String get world_memo_sync_failed1 =>
      'La synchronisation a temporairement échoué. Les notes précédemment chargées sont affichées.';

  @override
  String get world_memo_server_no_id1 =>
      'Le serveur n’a pas renvoyé d’identifiant de note';

  @override
  String world_memo_save_failed1(String error) {
    return 'Échec de l’enregistrement : $error';
  }

  @override
  String get world_memo_delete_title1 => 'Supprimer la note ?';

  @override
  String get world_memo_delete_warning1 => 'Cette action est irréversible.';

  @override
  String get world_memo_cancel1 => 'Annuler';

  @override
  String get world_memo_delete1 => 'Supprimer';

  @override
  String world_memo_cancel_reminder_failed1(String error) {
    return 'Note supprimée, mais impossible d’annuler le rappel sur l’ancien appareil : $error';
  }

  @override
  String world_memo_delete_failed1(String error) {
    return 'Échec de la suppression : $error';
  }

  @override
  String get world_memo_title1 => 'Notes';

  @override
  String world_memo_world_personal1(String worldName) {
    return '$worldName | Notes personnelles';
  }

  @override
  String get world_memo_sync_notice1 =>
      'Les heures de rappel sont synchronisées entre les appareils. Les appareils connectés ayant autorisé les notifications reçoivent des notifications push.';

  @override
  String get world_memo_loading1 => 'Chargement…';

  @override
  String get world_memo_empty1 =>
      'Aucune note. Appuyez sur + pour en ajouter une.';

  @override
  String world_memo_reminder_date1(String date) {
    return 'Rappel : $date';
  }

  @override
  String get world_memo_reminder_future1 =>
      'Le rappel doit être programmé dans le futur';

  @override
  String get world_memo_content_required1 =>
      'Saisissez d’abord le contenu de la note';

  @override
  String get world_memo_edit_title1 => 'Modifier la note';

  @override
  String get world_memo_add_title1 => 'Nouvelle note';

  @override
  String get world_memo_content_label1 => 'Contenu de la note';

  @override
  String get world_memo_content_hint1 =>
      'Écrivez ce que vous souhaitez retenir…';

  @override
  String get world_memo_reminder_settings1 => 'Paramètres du rappel';

  @override
  String get world_memo_no_reminder1 => 'Aucun rappel défini';

  @override
  String get world_memo_reminder_choose1 =>
      'Choisissez une date et une heure pour un rappel synchronisé';

  @override
  String get world_memo_clear_reminder1 => 'Effacer la date du rappel';

  @override
  String get world_memo_save1 => 'Enregistrer la note';

  @override
  String get world_chat_open_world1 => 'Monde ouvert';

  @override
  String get world_chat_flower_sync1 =>
      'Impossible de synchroniser le solde de fleurs';

  @override
  String get world_chat_web_store_unavailable1 =>
      'L\'achat de fleurs n\'est pas disponible sur le Web';

  @override
  String get world_chat_sync_unavailable1 =>
      'La synchronisation en temps réel est indisponible. Rouvrez le chat pour charger l\'historique.';

  @override
  String get world_chat_stopped1 => 'Génération arrêtée. Aucune fleur déduite.';

  @override
  String get world_chat_cannot_stop1 =>
      'La réponse est peut-être déjà terminée. Vérifiez le chat et vos fleurs.';

  @override
  String get world_chat_stop_retry1 => 'Impossible d\'arrêter. Réessayez.';

  @override
  String get world_chat_connection_failed1 => 'Échec de la connexion';

  @override
  String get world_chat_network_failed1 => 'Réseau temporairement indisponible';

  @override
  String get world_chat_no_regenerate1 => 'Aucune réponse à régénérer';

  @override
  String get world_chat_paid_regenerate1 => 'Régénération payante';

  @override
  String get world_chat_cancel1 => 'Annuler';

  @override
  String get world_chat_confirm1 => 'Confirmer';

  @override
  String get world_chat_no_continue1 => 'Aucune histoire à poursuivre';

  @override
  String get world_chat_no_save1 => 'Aucune conversation à enregistrer';

  @override
  String get world_chat_loading1 => 'Le chat est en cours de chargement';

  @override
  String get world_chat_unnamed_character1 => 'Personnage sans nom';

  @override
  String get world_chat_bg_wait1 =>
      'Vous pourrez changer le fond une fois le chat chargé';

  @override
  String get world_chat_sign_in1 => 'Connectez-vous d\'abord';

  @override
  String get world_chat_choose_mode1 => 'Choisir un mode du monde';

  @override
  String get world_chat_mode_charge_expl1 =>
      'Les fleurs sont déduites selon le mode pour chaque réponse réussie ; les échecs sont gratuits.';

  @override
  String get world_chat_photo_selected1 => 'Photo sélectionnée';

  @override
  String get world_chat_got_it1 => 'Compris';

  @override
  String get world_chat_status_settings1 => 'Paramètres d\'état du monde';

  @override
  String get world_chat_save_settings1 => 'Enregistrer les paramètres';

  @override
  String get world_chat_status_saved1 =>
      'Préférences d\'état enregistrées pour ce monde';

  @override
  String get world_chat_not_ready1 => 'Le chat du monde n\'est pas encore prêt';

  @override
  String get world_chat_enter_first1 => 'Entrez d\'abord dans le chat du monde';

  @override
  String get world_chat_photo1 => 'Photo';

  @override
  String get world_chat_profile1 => 'Profil';

  @override
  String get world_chat_interaction1 => 'Interactions';

  @override
  String get world_chat_theater1 => 'Théâtre';

  @override
  String get world_chat_status1 => 'Statut';

  @override
  String get world_chat_secret1 => 'Chapitres secrets';

  @override
  String get world_chat_mood1 => 'Humeur';

  @override
  String get world_chat_outfit1 => 'Tenue';

  @override
  String get world_chat_relationship1 => 'Relation';

  @override
  String get world_chat_thought1 => 'Pensées';

  @override
  String get world_chat_weather1 => 'Météo';

  @override
  String get world_chat_current_state1 => 'État actuel';

  @override
  String get world_chat_action1 => 'Action';

  @override
  String get world_chat_affinity1 => 'Affinité';

  @override
  String get world_chat_generating1 => 'Le monde poursuit doucement son cours…';

  @override
  String get world_chat_screenshot1 => 'Partager une capture';

  @override
  String get world_chat_copy1 => 'Copier le contenu';

  @override
  String get world_chat_copied1 => 'Copié';

  @override
  String get world_chat_edit1 => 'Modifier';

  @override
  String get world_chat_delete1 => 'Supprimer';

  @override
  String get world_chat_report1 => 'Signaler la conversation';

  @override
  String get world_chat_feedback1 => 'Envoyer un avis';

  @override
  String get world_chat_edit_segment1 => 'Modifier le passage du personnage';

  @override
  String get world_chat_save1 => 'Enregistrer';

  @override
  String get world_chat_updated1 => 'Message mis à jour';

  @override
  String get world_chat_delete_segment1 => 'Supprimer le passage';

  @override
  String get world_chat_deleted_segment1 => 'Passage supprimé';

  @override
  String get world_chat_edit_message1 => 'Modifier le message';

  @override
  String get world_chat_edit_hint1 => 'Modifiez votre texte';

  @override
  String get world_chat_delete_conversation1 => 'Supprimer la conversation';

  @override
  String get world_chat_no_chat1 => 'Aucune conversation pour l\'instant';

  @override
  String get world_chat_cancel_select1 => 'Annuler la sélection';

  @override
  String get world_chat_input_hint1 => 'Écrivez votre histoire…';

  @override
  String get world_chat_screenshot_done1 => 'Votre instant spécial est prêt';

  @override
  String get world_chat_screenshot_style1 => 'Changer les couleurs de capture';

  @override
  String get world_chat_reselect1 => 'Sélectionner à nouveau';

  @override
  String get world_chat_download_share1 => 'Télécharger et partager';

  @override
  String get world_records_summary_title1 => 'Résumé de l’histoire';

  @override
  String world_records_loaded_count1(int count) {
    return '$count messages chargés et classés dans l’ordre de l’histoire.';
  }

  @override
  String get world_records_auto_summary_pending1 =>
      'Seuls les échanges chargés sont repris ; le résumé automatique par IA n’est pas encore disponible.';

  @override
  String get world_records_empty_story1 =>
      'Aucune histoire à revoir pour le moment';

  @override
  String get world_records_narrator_name1 => 'Narrateur du monde';

  @override
  String get world_records_relationships_title1 =>
      'Relations entre personnages';

  @override
  String get world_records_affinity_note1 =>
      'L’affinité est calculée séparément pour chaque personnage officiel ; les PNJ temporaires ne sont pas notés.';

  @override
  String get world_records_empty_characters1 =>
      'Aucune donnée de personnage officiel pour le moment';

  @override
  String world_records_affinity_score_with_next1(int score, int next) {
    return 'Affinité $score / $next';
  }

  @override
  String world_records_affinity_score_only1(int score) {
    return 'Affinité $score';
  }

  @override
  String world_records_relationship_stage1(int stage) {
    return 'Niveau de relation $stage';
  }

  @override
  String get world_records_local_memo_read_failed1 =>
      'Impossible de charger la note locale';

  @override
  String get world_records_memo_saved_local1 =>
      'Note enregistrée sur cet appareil';

  @override
  String get world_records_memo_save_failed1 =>
      'Impossible d’enregistrer la note';

  @override
  String get world_records_memo_unsaved1 => 'Note non enregistrée';

  @override
  String get world_records_memo_save_before_exit1 =>
      'Enregistrer avant de quitter ?';

  @override
  String get world_records_continue_editing1 => 'Continuer à modifier';

  @override
  String get world_records_save_and_exit1 => 'Enregistrer et quitter';

  @override
  String get world_records_world_memo_title1 => 'Note pour ce monde';

  @override
  String get world_records_save1 => 'Enregistrer';

  @override
  String get world_records_memo_local_disclaimer1 =>
      'Note privée | Cette version est stockée uniquement sur cet appareil, sans envoi à l’IA ni synchronisation entre appareils.';

  @override
  String get world_records_memo_hint1 =>
      'Notez les indices trouvés, vos projets ou ce que vous aimeriez dire aux personnages…';

  @override
  String get world_records_narrator_short1 => 'Narrateur';

  @override
  String get world_records_summary_service_missing1 =>
      'Le service de résumé (worldStoryMemory) n’est pas encore déployé. Déployez-le puis rouvrez la page.';

  @override
  String get world_records_summary_load_failed1 =>
      'Impossible de charger le résumé. Réessayez plus tard.';

  @override
  String get world_records_summary_intro1 =>
      'Chaque rencontre et chaque choix font partie de l’histoire. Les moments importants et les relations sont conservés ici au fil de votre aventure.';

  @override
  String get world_records_summary_empty1 =>
      'L’histoire continue. Ses moments marquants apparaîtront bientôt ici.';

  @override
  String get world_search_title1 => 'Rechercher des conversations';

  @override
  String get world_search_hint1 =>
      'Rechercher des personnages, des dialogues ou des narrations';

  @override
  String get world_search_clear1 => 'Effacer la recherche';

  @override
  String get world_search_start1 => 'Saisissez un mot-clé pour rechercher';

  @override
  String world_search_results1(int count) {
    return '$count résultats trouvés';
  }

  @override
  String get world_search_empty_prompt1 =>
      'Rechercher des joueurs, personnages et narrations';

  @override
  String get world_search_no_results1 => 'Aucune conversation correspondante';

  @override
  String get world_search_unknown_speaker1 => 'Personnage inconnu';

  @override
  String get world_search_collapse1 => 'Réduire';

  @override
  String get world_search_expand1 => 'Développer';

  @override
  String get world_search_scope1 =>
      'Recherche limitée aux 200 derniers messages chargés du chat';

  @override
  String get world_menu_subtitle1 =>
      'Monde ouvert · Fonctionnalités ajoutées progressivement';

  @override
  String get worldAboutUsTitle => 'À propos de nous';

  @override
  String get worldAboutUsAddMemory => 'Ajouter un souvenir';

  @override
  String get worldAboutUsEditMemory => 'Modifier le souvenir';

  @override
  String get worldAboutUsAddSharedMemory => 'Ajouter un souvenir partagé';

  @override
  String get worldAboutUsEditSharedMemory => 'Modifier un souvenir partagé';

  @override
  String get worldAboutUsMemoryHint =>
      'Notez les relations et les événements communs à retenir dans l’histoire de ce monde';

  @override
  String get worldAboutUsCancel => 'Annuler';

  @override
  String get worldAboutUsSave => 'Enregistrer';

  @override
  String get worldAboutUsDelete => 'Supprimer';

  @override
  String get worldAboutUsSaved => 'Souvenir partagé enregistré';

  @override
  String worldAboutUsSaveFailed(String error) {
    return 'Échec de l’enregistrement : $error';
  }

  @override
  String get worldAboutUsSavePermissionHint =>
      ' (Vérifiez les règles d’accès Firestore.)';

  @override
  String get worldAboutUsDeleteConfirmTitle =>
      'Supprimer ce souvenir partagé ?';

  @override
  String get worldAboutUsDeleteConfirmBody =>
      'Une fois supprimé, ce souvenir ne sera plus accessible à l’IA.';

  @override
  String get worldAboutUsDeleted => 'Souvenir partagé supprimé';

  @override
  String worldAboutUsDeleteFailed(String error) {
    return 'Échec de la suppression : $error';
  }

  @override
  String get worldAboutUsSignInRequired =>
      'Connectez-vous pour consulter les souvenirs partagés.';

  @override
  String get worldAboutUsDescription =>
      'Les souvenirs partagés de cette histoire sont conservés ici.';

  @override
  String worldAboutUsLoadFailed(String error) {
    return 'Impossible de charger les souvenirs. Vérifiez les autorisations Firestore : $error';
  }

  @override
  String get worldAboutUsEmpty => 'Aucun souvenir partagé pour le moment.';

  @override
  String get worldAboutUsEditTooltip => 'Modifier le souvenir';

  @override
  String get worldAboutUsDeleteTooltip => 'Supprimer le souvenir';

  @override
  String get weeklyRecommendations => 'Sélection de la semaine';

  @override
  String get profile_delete_confirm_message =>
      'Cette suppression est irréversible. Cette identité sera désactivée dans les conversations qui l\'utilisent, mais l\'historique sera conservé.';

  @override
  String get world_menu_chat_section1 => 'Discussion';

  @override
  String get world_menu_search1 => 'Rechercher des conversations';

  @override
  String get world_menu_save_transcript1 => 'Enregistrer l’historique';

  @override
  String get world_menu_memories_background1 => 'Souvenirs et arrière-plans';

  @override
  String get world_menu_relations_section1 => 'Relations du monde';

  @override
  String get world_menu_story_summary1 => 'Résumé de l’histoire';

  @override
  String get world_menu_relationships1 => 'Relations entre personnages';

  @override
  String get world_menu_memos1 => 'Notes';

  @override
  String get world_menu_memory_section1 => 'Gestion des souvenirs';

  @override
  String get world_menu_reset_progress1 =>
      'Réinitialiser la progression du monde';

  @override
  String get world_chat_book_confirm1 => 'OK';

  @override
  String get world_custom_scene_title_required1 =>
      'Veuillez saisir un titre pour la scène.';

  @override
  String get world_custom_scene_description_required1 =>
      'Veuillez saisir une description de la scène.';

  @override
  String get world_custom_scene_save_failed1 =>
      'Échec de l’enregistrement. Veuillez réessayer plus tard.';

  @override
  String get world_custom_scene_edit_title1 => 'Modifier la scène';

  @override
  String get world_custom_scene_add_title1 => 'Ajouter une scène';

  @override
  String get world_discovery_share_desc1 =>
      'Entrez dans le monde ouvert d’un créateur et commencez votre propre histoire.';

  @override
  String world_discovery_share_text1(
      String title, String description, String link) {
    return 'Lianlian Shiguang · Invitation au monde ouvert\n\n« $title »\n\n$description\n\nExplorer : $link';
  }

  @override
  String get world_discovery_brand1 => 'Lianlian Shiguang';

  @override
  String get world_discovery_invite1 => 'Invitation au monde ouvert';

  @override
  String get world_discovery_scan1 => 'Scannez pour télécharger';

  @override
  String get world_discovery_cancel1 => 'Annuler';

  @override
  String get world_discovery_share_button1 => 'Partager l’invitation';

  @override
  String get world_discovery_share_missing_card1 =>
      'Carte d’invitation introuvable';

  @override
  String get world_discovery_share_image_failed1 =>
      'Impossible de générer l’image à partager';

  @override
  String get world_discovery_share_failed1 =>
      'Échec du partage de l’invitation. Veuillez réessayer.';

  @override
  String get world_discovery_story_open1 => 'Début de l’histoire';

  @override
  String get world_discovery_story_unset1 => 'Aucun début d’histoire défini';

  @override
  String get world_discovery_first_unset1 => 'Aucune première réplique définie';

  @override
  String get world_discovery_background_title1 =>
      'Contexte et description du monde';

  @override
  String world_discovery_era1(String era) {
    return 'Époque : $era';
  }

  @override
  String get world_discovery_background_unset1 => 'Aucun contexte défini';

  @override
  String get world_discovery_background_full1 => 'Histoire complète du monde';

  @override
  String get world_discovery_people_unset1 => 'Aucun personnage défini';

  @override
  String get world_discovery_people_intro1 => 'Présentation des personnages';

  @override
  String get world_discovery_appearance_unset1 => 'Apparence non précisée';

  @override
  String get world_discovery_creator_unset1 =>
      'Aucune information sur le créateur';

  @override
  String get world_discovery_creator1 => 'Créateur';

  @override
  String get world_discovery_creator_load_failed1 =>
      'Impossible de charger les informations du créateur';

  @override
  String world_discovery_world_load_failed1(String error) {
    return 'Échec du chargement du monde ouvert : $error';
  }

  @override
  String get world_discovery_unpublished1 => 'Ce monde n’est pas public';

  @override
  String get world_discovery_open_world1 => 'Monde ouvert';

  @override
  String get world_discovery_share_tooltip1 => 'Partager le monde ouvert';

  @override
  String get world_discovery_world_background1 => 'Contexte du monde';

  @override
  String get world_edit_custom_status_title1 =>
      'Format de réponse / barre d’état personnalisés';

  @override
  String get world_edit_custom_status_hint1 =>
      'Facultatif. Définissez un modèle de barre d’état pour les interactions dans le monde, par exemple l’heure, le lieu ou l’état des personnages. Ce contenu ne fait pas partie de la présentation publique.';

  @override
  String get world_edit_custom_status_field1 =>
      'Contenu de la barre d’état personnalisée';

  @override
  String get world_discovery_not_playable1 =>
      'Ce monde ouvert n’est pas encore jouable.';

  @override
  String get world_discovery_enter1 => 'Entrer dans le monde';

  @override
  String get world_edit_login_required1 => 'Veuillez vous connecter';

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
  String get world_edit_save_draft_question1 => 'Enregistrer le brouillon ?';

  @override
  String get world_edit_save_draft_explain1 =>
      'Enregistrer ce monde avant de quitter ? Les modifications non enregistrées seront perdues.';

  @override
  String get world_edit_discard1 => 'Ne pas enregistrer';

  @override
  String get world_edit_cancel1 => 'Annuler';

  @override
  String get world_edit_save_draft1 => 'Enregistrer le brouillon';

  @override
  String get world_edit_world_name1 => 'Nom du monde ouvert *';

  @override
  String get world_edit_world_images1 =>
      'World images (up to 6; first image is the cover)';

  @override
  String get world_edit_cover1 => 'Couverture';

  @override
  String get world_edit_set_cover1 => 'Définir comme couverture';

  @override
  String get world_edit_short_pitch1 =>
      'One-line card description (optional, up to 60 characters)';

  @override
  String get world_edit_public_summary1 => 'Public world description ';

  @override
  String get world_edit_creator_message_optional1 =>
      'Message du créateur (facultatif)';

  @override
  String get world_discovery_creator_message1 => 'Message du créateur';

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
  String get world_edit_main_characters1 => 'Personnages principaux';

  @override
  String get world_edit_main_subtitle1 =>
      'Important characters who appear frequently in this world';

  @override
  String get world_edit_npc_subtitle1 =>
      'Other characters who may become interaction partners as the story unfolds';

  @override
  String world_edit_people_count1(int count) {
    return '$count personnages';
  }

  @override
  String get world_edit_role_unset1 => 'Role / occupation not set';

  @override
  String get world_edit_remove_person1 => 'Remove character';

  @override
  String world_edit_add_person1(String type) {
    return 'Ajouter $type';
  }

  @override
  String get world_edit_add_secret1 => 'Ajouter un chapitre secret';

  @override
  String get world_edit_edit_secret1 => 'Modifier le chapitre secret';

  @override
  String get world_edit_chapter_title1 => 'Titre du chapitre *';

  @override
  String get world_edit_unlock_condition1 =>
      'Unlock condition (description for server evaluation) *';

  @override
  String get world_edit_secret_content1 => 'Contenu secret *';

  @override
  String get world_edit_confirm1 => 'Confirmer';

  @override
  String get world_edit_story_opening1 => 'Début de l’histoire *';

  @override
  String get world_edit_first_line1 => 'Première réplique de l’histoire *';

  @override
  String get world_edit_secret_chapters1 => 'Chapitres secrets';

  @override
  String get world_edit_secret_explain1 =>
      'Secret chapters are stored privately. Publishing the world does not reveal them; players must meet story conditions to unlock them.';

  @override
  String get world_edit_add_secret_max1 => 'Add secret chapter (up to 12)';

  @override
  String get world_edit_publish_settings1 => 'Paramètres de publication';

  @override
  String get world_edit_private_world1 => 'Monde privé';

  @override
  String get world_edit_private_world_desc1 =>
      'Vous seul pouvez jouer et tester ; les autres joueurs ne peuvent pas entrer';

  @override
  String get world_edit_public_world1 => 'Monde public';

  @override
  String get world_edit_public_world_desc1 =>
      'Les autres joueurs peuvent entrer et progresser dans leur propre histoire';

  @override
  String get world_edit_create_world1 => 'Créer un monde ouvert';

  @override
  String get world_edit_basic_tab1 => 'Paramètres de base';

  @override
  String get world_edit_characters_tab1 => 'Personnages du monde';

  @override
  String get world_edit_story_tab1 => 'Paramètres du récit';

  @override
  String get world_edit_publish_world1 => 'Publier le monde ouvert';

  @override
  String get world_edit_name_required1 =>
      'Veuillez saisir le nom du personnage';

  @override
  String world_edit_edit_person1(String type) {
    return 'Modifier $type';
  }

  @override
  String get world_edit_upload_photo1 => 'Importer une photo (facultatif)';

  @override
  String get world_edit_allow_photo1 =>
      'Allow generating other images from this character\'s photo';

  @override
  String get world_edit_allow_photo_explain1 =>
      'Use this character\'s photo as a reference only when appropriate for the story. Chatting and ordinary gifts still work if disabled. Set separately for each character.';

  @override
  String get world_edit_name1 => 'Nom *';

  @override
  String get world_edit_gender1 => 'Genre / identité de genre';

  @override
  String get world_edit_birthday1 => 'Anniversaire (ex. : 16 mai)';

  @override
  String get world_edit_age1 => 'Âge';

  @override
  String get world_edit_role1 => 'Rôle / profession';

  @override
  String get world_edit_appearance1 => 'Apparence';

  @override
  String get world_edit_personality1 => 'Personnalité et profil';

  @override
  String get world_edit_background1 => 'Passé du personnage';

  @override
  String get world_edit_relationships1 => 'Relations avec les autres';

  @override
  String get world_edit_speech_style1 => 'Façon de parler / ton';

  @override
  String get world_edit_dialogue_examples1 =>
      'Exemples de dialogue (pour l’IA)';

  @override
  String get world_edit_save_person1 => 'Enregistrer le personnage';

  @override
  String get world_edit_tag_mystery1 => 'Suspense';

  @override
  String get world_edit_tag_horror1 => 'Horreur';

  @override
  String get world_edit_tag_romance1 => 'Romance';

  @override
  String get world_edit_tag_modern_fantasy1 => 'Fantasy urbaine';

  @override
  String get world_edit_tag_school1 => 'École';

  @override
  String get world_edit_tag_ensemble1 => 'Récit choral';

  @override
  String get world_edit_tag_adventure1 => 'Aventure';

  @override
  String get world_edit_tag_daily1 => 'Vie quotidienne';

  @override
  String get world_edit_tag_detective1 => 'Enquête';

  @override
  String get world_edit_tag_otherworld1 => 'Autre monde';

  @override
  String get chooseNpc1 => 'Choisir un PNJ';

  @override
  String get chooseInteractionTarget1 => 'Choisir un partenaire';

  @override
  String get unnamedCharacter1 => 'Personnage sans nom';

  @override
  String get chooseTargetFirst1 => 'Choisissez d’abord un partenaire';

  @override
  String get confirmGift1 => 'Confirmer le cadeau';

  @override
  String giftConfirmDetail1(String target, String gift, int cost) {
    return 'Envoyer $gift à $target coûte $cost fleurs. Les points ne sont déduits qu’après une réponse réussie de l’IA.';
  }

  @override
  String get cancel1 => 'Annuler';

  @override
  String get send1 => 'Envoyer';

  @override
  String get sendLocationTitle1 => 'Envoyer un lieu (3 fleurs)';

  @override
  String get customLocation1 => 'Lieu personnalisé';

  @override
  String get confirm1 => 'Confirmer';

  @override
  String get cafe1 => 'Café';

  @override
  String get park1 => 'Parc';

  @override
  String get restaurant1 => 'Restaurant';

  @override
  String get street1 => 'Rue';

  @override
  String get giftHeart1 => 'Cœur';

  @override
  String get giftFlower1 => 'Fleur';

  @override
  String get giftSun1 => 'Soleil';

  @override
  String get giftConfetti1 => 'Confettis';

  @override
  String get giftCoffee1 => 'Café';

  @override
  String get giftCake1 => 'Gâteau';

  @override
  String get interactionPlayTitle1 => 'Interactions';

  @override
  String interactionTargetLabel1(String target) {
    return 'Partenaire : $target';
  }

  @override
  String get intimateInteraction1 => 'Interactions proches';

  @override
  String get poke1 => 'Taquiner';

  @override
  String get hug1 => 'Faire un câlin';

  @override
  String get holdHands1 => 'Se tenir la main';

  @override
  String get gifts1 => 'Cadeaux';

  @override
  String get funActivities1 => 'Activités amusantes';

  @override
  String get sendLocation1 => 'Envoyer un lieu';

  @override
  String get diceDuel1 => 'Duel de dés';

  @override
  String get world_profile_name_too_long1 =>
      'Le nom du personnage de ce monde ne doit pas dépasser 40 caractères. Raccourcissez-le avant d’enregistrer.';

  @override
  String get world_profile_identity_too_long1 =>
      'Les informations du personnage dépassent 2 000 caractères. Raccourcissez-les avant d’enregistrer.';

  @override
  String get world_relationship_live_title1 => 'Relations entre personnages';

  @override
  String get world_relationship_live_load_failed1 =>
      'Impossible de charger les relations. Vérifiez les autorisations Firestore.';

  @override
  String get world_relationship_live_no_people1 =>
      'Aucun personnage n’a encore été créé dans ce monde.';

  @override
  String get world_relationship_live_not_met1 =>
      'Relation actuelle : Pas encore rencontrés';

  @override
  String get world_relationship_live_first_meeting1 => 'Première rencontre';

  @override
  String world_relationship_live_current_relation1(String relation) {
    return 'Relation actuelle : $relation';
  }

  @override
  String get world_relationship_live_thought_title1 =>
      'Pensées actuelles sur le joueur';

  @override
  String get world_relationship_live_thought_pending1 =>
      'Une impression se formera au fil des interactions.';

  @override
  String world_scene_full_load_error1(String error) {
    return 'Impossible de charger les scènes : $error';
  }

  @override
  String get world_scene_full_delete_title1 => 'Supprimer la scène';

  @override
  String world_scene_full_delete_confirm1(String title) {
    return 'Supprimer « $title » ?';
  }

  @override
  String get world_scene_full_cancel1 => 'Annuler';

  @override
  String get world_scene_full_delete1 => 'Supprimer';

  @override
  String world_scene_full_delete_error1(String error) {
    return 'Échec de la suppression : $error';
  }

  @override
  String get world_scene_full_missing_fields1 =>
      'Renseignez le titre et la description de la scène.';

  @override
  String world_scene_full_activate_error1(String error) {
    return 'Échec du lancement : $error';
  }

  @override
  String get world_scene_full_end_title1 => 'Terminer la scène';

  @override
  String get world_scene_full_end_confirm1 => 'Terminer la scène en cours ?';

  @override
  String world_scene_full_end_error1(String error) {
    return 'Échec de la fin de scène : $error';
  }

  @override
  String get world_scene_full_unnamed1 => 'Scène sans titre';

  @override
  String world_scene_full_opening1(String opening) {
    return 'Ouverture : $opening';
  }

  @override
  String get world_scene_full_edit1 => 'Modifier';

  @override
  String get world_scene_full_start1 => 'Commencer la scène';

  @override
  String get world_scene_full_creator_empty1 =>
      'Aucune scène de créateur pour le moment';

  @override
  String get world_scene_full_custom_empty1 =>
      'Vous n’avez encore créé aucune scène';

  @override
  String get world_scene_full_add1 => 'Nouvelle scène';

  @override
  String get world_scene_full_page_title1 => 'Scènes';

  @override
  String get world_scene_full_creator_tab1 => 'Scènes du créateur';

  @override
  String get world_scene_full_custom_tab1 => 'Mes scènes';

  @override
  String world_scene_full_active1(String title) {
    return 'Scène en cours : $title';
  }

  @override
  String get world_scene_required1 =>
      'Saisissez un titre et une description de scène';

  @override
  String get world_scene_title1 => 'Scènes';

  @override
  String get world_scene_beta_notice1 =>
      'Version bêta des scènes : elles utilisent l’IA du chat du monde. Les sauvegardes dédiées et l’API officielle de lancement ne sont pas encore disponibles.';

  @override
  String get world_scene_creator_scenes1 => 'Scènes du créateur';

  @override
  String get world_scene_no_creator_scenes1 =>
      'Aucune scène de créateur disponible pour ce monde';

  @override
  String get world_scene_custom_scenes1 => 'Créer une scène';

  @override
  String get world_scene_name1 => 'Titre de la scène';

  @override
  String get world_scene_setup1 =>
      'Contexte, lieu, personnages et situation de départ';

  @override
  String get world_scene_start1 => 'Démarrer la scène';

  @override
  String get worldSearchTitle1 => 'Rechercher des mondes ouverts';

  @override
  String get worldSearchHint1 => 'Rechercher un monde, un créateur ou un tag';

  @override
  String get worldSearchClear1 => 'Effacer la recherche';

  @override
  String get worldSearchEmpty1 => 'Aucun monde ouvert correspondant';

  @override
  String get worldSearchTrending1 => 'Mondes populaires';

  @override
  String get worldSearchResults1 => 'Résultats de recherche';

  @override
  String get worldSearchUnnamed1 => 'Monde sans nom';

  @override
  String worldSearchCreator1(String creator) {
    return 'Créateur : $creator';
  }

  @override
  String get world_secret_chapters_title1 => 'Chapitres secrets';

  @override
  String get world_secret_chapters_close1 => 'Fermer';

  @override
  String get world_secret_chapters_read_failed1 =>
      'Impossible de lire ce chapitre secret pour le moment';

  @override
  String get world_secret_chapters_retry1 =>
      'Échec du chargement. Touchez pour réessayer';

  @override
  String get world_secret_chapters_empty1 =>
      'Le créateur n’a pas encore ajouté de chapitres secrets';

  @override
  String world_secret_chapters_locked_chapter1(String number) {
    return 'Chapitre $number · ???';
  }

  @override
  String get world_secret_chapters_unlocked1 =>
      'Déverrouillé · Touchez pour lire';

  @override
  String get world_secret_chapters_locked1 =>
      'Verrouillé · Continuez à explorer l’histoire';

  @override
  String world_timeline_load_failed1(String error) {
    return 'Impossible de charger le résumé : $error';
  }

  @override
  String get world_timeline_edit_summary1 => 'Modifier le résumé de l’histoire';

  @override
  String get world_timeline_cancel1 => 'Annuler';

  @override
  String get world_timeline_save1 => 'Enregistrer';

  @override
  String world_timeline_save_failed1(String error) {
    return 'Échec de l’enregistrement : $error';
  }

  @override
  String get world_timeline_delete_summary1 => 'Supprimer le résumé';

  @override
  String get world_timeline_delete_confirm1 =>
      'Supprimer ce souvenir de l’histoire ?';

  @override
  String get world_timeline_delete1 => 'Supprimer';

  @override
  String world_timeline_delete_failed1(String error) {
    return 'Échec de la suppression : $error';
  }

  @override
  String get world_timeline_our_story1 => 'Notre histoire';

  @override
  String get world_timeline_retry1 => 'Réessayer';

  @override
  String get world_timeline_empty1 =>
      'L’histoire continue de se dérouler. De nouvelles entrées apparaîtront au fil de votre aventure.';

  @override
  String get world_timeline_recent1 => 'Entrée récente';

  @override
  String get world_timeline_edit1 => 'Modifier';

  @override
  String get echo_login_to_post1 =>
      'Connectez-vous pour laisser un écho temporel';

  @override
  String get echo_limit1 =>
      'Chaque joueur peut laisser jusqu’à 3 échos dans le même monde ouvert';

  @override
  String get echo_count_fail1 =>
      'Impossible de vérifier le nombre d’échos. Réessayez plus tard.';

  @override
  String get echo_compose_title1 => 'Laisser un écho temporel';

  @override
  String get echo_compose_desc1 =>
      'Choisissez une carte et écrivez ce que vous souhaitez laisser.';

  @override
  String get echo_compose_hint1 => 'Que souhaitez-vous dire dans ce monde ?';

  @override
  String get echo_send1 => 'Publier l’écho';

  @override
  String get echo_player1 => 'Joueur';

  @override
  String get echo_sent1 => 'Votre écho temporel a été publié';

  @override
  String get echo_post_fail1 =>
      'Publication impossible. Vérifiez les autorisations et le réseau.';

  @override
  String get echo_login1 => 'Veuillez vous connecter';

  @override
  String get echo_like_fail1 => 'Échec du J’aime';

  @override
  String get echo_delete_title1 => 'Supprimer cet écho temporel ?';

  @override
  String get echo_delete_warning1 => 'Cette action est irréversible.';

  @override
  String get echo_cancel1 => 'Annuler';

  @override
  String get echo_delete1 => 'Supprimer';

  @override
  String get echo_deleted1 => 'Écho temporel supprimé';

  @override
  String get echo_delete_fail1 => 'Échec de la suppression';

  @override
  String get echo_reason_inappropriate1 => 'Contenu inapproprié';

  @override
  String get echo_reason_harassment1 => 'Harcèlement ou attaque';

  @override
  String get echo_reason_spam1 => 'Spam';

  @override
  String get echo_reason_other1 => 'Autre';

  @override
  String get echo_report_title1 => 'Signaler un écho temporel';

  @override
  String get echo_already_reported1 => 'Vous avez déjà signalé cet écho';

  @override
  String get echo_report_received1 => 'Signalement reçu';

  @override
  String get echo_report_fail1 => 'Échec du signalement';

  @override
  String get echo_options1 => 'Options de l’écho';

  @override
  String get echo_delete_option1 => 'Supprimer l’écho';

  @override
  String get echo_report_option1 => 'Signaler l’écho';

  @override
  String get echo_wall_title1 => 'Échos temporels';

  @override
  String get echo_add1 => 'Laisser un écho';

  @override
  String get echo_load_fail1 =>
      'Impossible de charger les échos. Vérifiez les autorisations Firestore.';

  @override
  String get echo_empty1 =>
      'Aucun écho pour le moment. Laissez la première histoire.';

  @override
  String get store_pack_30_name1 => 'Pack Première Rencontre';

  @override
  String get store_pack_70_name1 => 'Pack Flirt';

  @override
  String get store_pack_120_name1 => 'Pack Cœur Battant';

  @override
  String get store_pack_190_name1 => 'Pack Passion';

  @override
  String get store_pack_250_name1 => 'Pack Âme Sœur';

  @override
  String get store_pack_330_name1 => 'Pack Dévouement';

  @override
  String get store_pack_450_name1 => 'Pack Confiance';

  @override
  String get store_pack_520_name1 => 'Pack Je t’aime';

  @override
  String get store_pack_690_name1 => 'Pack Lune de Miel';

  @override
  String get store_pack_720_name1 => 'Pack Promesse';

  @override
  String get store_pack_750_name1 => 'Pack Ensemble';

  @override
  String get store_pack_830_name1 => 'Pack Amour Profond';

  @override
  String get store_pack_990_name1 => 'Pack Amour Durable';

  @override
  String get store_pack_1050_name1 => 'Pack L’Unique';

  @override
  String get store_pack_1290_name1 => 'Pack Amour Véritable';

  @override
  String get store_pack_1314_name1 => 'Pack Pour Toujours';

  @override
  String get store_pack_1930_name1 => 'Pack Serment';

  @override
  String get store_pack_2990_name1 => 'Pack Amants Éternels';

  @override
  String get characterEditWorldLore => 'Univers (configuration interne)';

  @override
  String get characterEditWorldLoreDescription =>
      'Contexte, règles, lieux et événements de l’univers utilisés par l’IA pour le jeu de rôle. Ces informations ne figurent pas sur la fiche du personnage.';

  @override
  String get characterEditWorldLoreHint =>
      'Ex. : contexte de l’univers, factions et organisations, règles particulières, événements importants…';

  @override
  String get shop_monthly_v2_name => 'Pacte lunaire';

  @override
  String get shop_monthly_v2_renewal =>
      'Valable 30 jours. Renouvellement manuel, sans prélèvement automatique.';

  @override
  String get monthly_v2_daily_title => 'Cadeau quotidien';

  @override
  String get monthly_v2_daily_desc =>
      'Récupérez 30 fleurs par jour dans le Journal des battements, pendant les 30 jours de validité du pass.';

  @override
  String get monthly_v2_topup_title => 'Bonus de recharge membre';

  @override
  String get monthly_v2_topup_desc =>
      'Recevez 5 % de fleurs en plus sur chaque pack pendant la validité du pass, sans limite d’achats. Cumulable avec le bonus du premier achat de chaque pack.';

  @override
  String get monthly_v2_collection_title => 'Collection exclusive';

  @override
  String get monthly_v2_collection_desc =>
      'Un cadre d’avatar, 8 autocollants et un fond de discussion. Récupérez-les dans la boîte aux lettres pour les conserver à vie. Chaque ensemble ne peut être obtenu qu’une fois.';

  @override
  String get monthly_v2_badge_title => 'Badge du Pacte lunaire';

  @override
  String get monthly_v2_badge_desc =>
      'Visible pendant la validité du pass et masqué à son expiration.';

  @override
  String get monthly_v2_max_total =>
      'Jusqu’à 1 150 fleurs en récupérant chaque cadeau quotidien';

  @override
  String get shop_v2_preview =>
      'Aperçu de test du 1er décembre · Utilisez le paiement de test de la plateforme';

  @override
  String shop_first_bonus_percent(int percent) {
    return '1er achat +$percent%';
  }

  @override
  String shop_member_bonus_percent(int percent) {
    return 'Membre +$percent%';
  }

  @override
  String get monthly_v2_task_locked =>
      'Activez le Pacte lunaire pour débloquer cette tâche.';

  @override
  String get heartbeat_tasks_load_failed =>
      'Impossible de charger les tâches. Revenez en arrière et réessayez.';

  @override
  String get passGuideV2Title => 'À qui s’adresse le pass ?';

  @override
  String get passGuideV2Content =>
      'Si vous discutez tous les jours, rechargez souvent ou aimez collectionner, le pass vous aide à prévoir votre budget de discussion. Si les récompenses gratuites vous suffisent, inutile de l’acheter.';

  @override
  String get monthly_v2_collection_claim =>
      'Récupérez votre collection exclusive dans la boîte aux lettres.';

  @override
  String reward_claim_named(String name) {
    return 'Reçu : $name';
  }

  @override
  String get comment_photo_reload => 'Recharger';

  @override
  String get limited_memory_permission =>
      'Impossible de générer ce souvenir actuellement. Vérifiez les conditions de l’événement et du personnage.';

  @override
  String get limited_memory_conditions =>
      'L’événement, le coût ou le solde de fleurs a peut-être changé. Vérifiez puis réessayez.';

  @override
  String get limited_memory_data_changed =>
      'Les données ont changé. Revérifiez l’image du personnage et les paramètres de l’événement.';

  @override
  String get limited_memory_status_unknown =>
      'Impossible de confirmer le résultat. Vérifiez à nouveau le statut.';

  @override
  String get limited_memory_refunded =>
      'La dernière génération a échoué. Le remboursement est terminé.';

  @override
  String get limited_memory_generate_again =>
      'Générer un autre souvenir exclusif';

  @override
  String get limited_memory_generate => 'Générer un souvenir exclusif';

  @override
  String limited_memory_confirm_cost(int cost) {
    return 'Coût : $cost fleurs. Chaque carte peut différer. Les cartes enregistrées ne seront pas remplacées ; un échec entraîne un remboursement automatique. Générer ?';
  }

  @override
  String get limited_memory_confirm_generate => 'Confirmer la génération';

  @override
  String get limited_memory_pending_short =>
      'Un souvenir est déjà en cours de traitement. Vérifiez plus tard.';

  @override
  String get limited_memory_weaving => 'Votre souvenir unique prend forme…';

  @override
  String limited_memory_count(int count) {
    return 'Souvenirs exclusifs collectionnés : $count';
  }

  @override
  String get limited_memory_latest => 'Voir le dernier souvenir';

  @override
  String get limited_memory_all_collection => 'Voir toute la collection';

  @override
  String get limited_memory_pending =>
      'Un souvenir est en cours sur votre compte. Vérifiez plus tard. Ne payez pas deux fois.';

  @override
  String get limited_memory_refresh => 'Vérifier à nouveau le statut';

  @override
  String get limited_memory_reference =>
      'Choisir une image de référence du personnage';

  @override
  String get limited_memory_no_image =>
      'Ce personnage n’a pas d’image utilisable actuellement.';

  @override
  String limited_memory_cost(int cost) {
    return 'Par génération : $cost fleurs';
  }

  @override
  String limited_memory_generate_again_cost(int cost) {
    return 'Générer à nouveau · $cost fleurs';
  }

  @override
  String limited_memory_generate_cost(int cost) {
    return 'Générer un souvenir exclusif · $cost fleurs';
  }

  @override
  String get limited_memory_regenerate_note =>
      'Vous pouvez générer à nouveau pendant l’événement ou supprimer des cartes de votre collection.';

  @override
  String get limited_memory_unavailable =>
      'La génération est indisponible pour cet événement ou chapitre. Les collections existantes restent accessibles.';

  @override
  String get limited_memory_image_retry =>
      'Image indisponible. Réessayez depuis votre collection.';

  @override
  String get limited_memory_saved =>
      'Enregistré définitivement dans vos archives Shiguang';

  @override
  String get limited_memory_view_collection => 'Voir la collection';

  @override
  String get limited_memory_delete_title => 'Supprimer ce souvenir exclusif ?';

  @override
  String get limited_memory_delete_notice =>
      'La suppression est irréversible et les fleurs dépensées ne seront pas remboursées. Vous pouvez payer pour générer à nouveau pendant l’événement. Les autres collections restent intactes.';

  @override
  String get limited_memory_delete => 'Supprimer le souvenir exclusif';

  @override
  String get role_agreement_call_loading => 'Appel du personnage · Chargement…';

  @override
  String get role_agreement_call_decline => 'Refuser';

  @override
  String get role_agreement_call_answer => 'Répondre';

  @override
  String get role_agreement_call_connecting => 'Connexion…';

  @override
  String get role_agreement_call_title =>
      'Rendez-vous Shiguang · Appel du personnage';

  @override
  String get role_agreement_call_ringing => 'Vous appelle…';

  @override
  String get role_agreement_call_cost =>
      '20 fleurs seront déduites à la connexion';

  @override
  String role_agreement_call_decline_error(String error) {
    return 'Refus impossible : $error';
  }

  @override
  String role_agreement_call_answer_error(String error) {
    return 'Impossible de répondre : $error';
  }

  @override
  String role_agreement_call_open_error(String error) {
    return 'Impossible d’ouvrir l’appel prévu : $error';
  }

  @override
  String get role_agreement_call_missing =>
      'Appel prévu introuvable. Recréez le rendez-vous.';

  @override
  String get role_agreement_call_unavailable =>
      'Impossible de répondre pour le moment. Réessayez plus tard.';

  @override
  String get role_agreement_call_already_answered =>
      'Cet appel a déjà été pris.';

  @override
  String get role_agreement_call_closed => 'L’écran d’appel est fermé';

  @override
  String get role_agreement_missing => 'Rendez-vous du personnage introuvable';

  @override
  String get role_agreement_call_ended_or_early =>
      'L’appel prévu est terminé ou n’est pas encore dû';

  @override
  String get role_agreement_call_character_missing =>
      'Personnage appelant introuvable';

  @override
  String get role_agreement_modify_confirm =>
      'Modifier le rendez-vous Shiguang ?';

  @override
  String role_agreement_original_time(String time) {
    return 'Initialement : $time';
  }

  @override
  String role_agreement_new_time(String time) {
    return 'Nouveau : $time';
  }

  @override
  String get role_agreement_keep_call => 'Conserver le mode d’appel initial';

  @override
  String get role_agreement_keep_notification =>
      'Conserver le rappel gratuit initial';

  @override
  String get role_agreement_modify_note =>
      'Avant confirmation, le rendez-vous reste inchangé et aucun second appel n’est créé.';

  @override
  String get role_agreement_keep_original => 'Conserver le rendez-vous initial';

  @override
  String get role_agreement_future_time =>
      'Choisissez une date et une heure futures';

  @override
  String role_agreement_modify_error(String error) {
    return 'Échec de la modification. Rendez-vous initial inchangé : $error';
  }

  @override
  String get role_agreement_updating => 'Mise à jour…';

  @override
  String get role_agreement_create => 'Créer un rendez-vous Shiguang ?';

  @override
  String get role_agreement_confirm_datetime => 'Confirmez la date et l’heure';

  @override
  String get role_agreement_free_notification =>
      'Rappel par message du personnage (gratuit)';

  @override
  String get role_agreement_paid_call =>
      'Appel du personnage (20 fleurs pour répondre)';

  @override
  String get role_agreement_schedule_note =>
      'Une notification sera programmée après confirmation. Les 20 fleurs ne seront déduites qu’après confirmation de la réponse à l’appel.';

  @override
  String role_agreement_save_error(String error) {
    return 'Impossible d’enregistrer le rendez-vous : $error';
  }

  @override
  String get role_agreement_confirm => 'Confirmer le rendez-vous';

  @override
  String get role_agreement_modified =>
      'Rendez-vous modifié. Aucun rappel à l’heure initiale.';

  @override
  String get role_agreement_created =>
      'Rendez-vous créé ! Consultez les rendez-vous dans le mémo du personnage.';

  @override
  String get role_agreement_dnd_on => 'Ne pas déranger activé (23:00–08:00)';

  @override
  String get role_agreement_dnd_settings => 'Réglages Ne pas déranger';

  @override
  String get role_agreement_dnd_title => 'Ne pas déranger pour les rendez-vous';

  @override
  String get role_agreement_dnd_disable_note =>
      'Ne pas déranger est actif de 23:00 à 08:00. Aucun rappel ni appel n’est envoyé pour les rendez-vous de cette période, et aucun rattrapage n’est prévu. Désactiver ?';

  @override
  String get role_agreement_dnd_enable_note =>
      'Activer Ne pas déranger de 23:00 à 08:00 ? Les rendez-vous seront marqués comme non envoyés et les appels ne seront pas répétés.';

  @override
  String get role_agreement_dnd_disable => 'Désactiver Ne pas déranger';

  @override
  String get role_agreement_dnd_enable => 'Activer Ne pas déranger';

  @override
  String role_agreement_dnd_error(String error) {
    return 'Échec du réglage Ne pas déranger : $error';
  }

  @override
  String get role_agreement_cancel_title =>
      'Annuler le rendez-vous du personnage ?';

  @override
  String get role_agreement_cancel_note =>
      'Après annulation, ce rendez-vous n’aura plus lieu.';

  @override
  String get role_agreement_confirm_cancel => 'Confirmer l’annulation';

  @override
  String get role_agreement_cancelled => 'Rendez-vous du personnage annulé';

  @override
  String get role_agreement_cannot_edit =>
      'Ce rendez-vous a commencé ou ne peut pas être modifié';

  @override
  String get role_agreement_chat_missing =>
      'Informations du chat du rendez-vous introuvables';

  @override
  String get role_agreement_edit => 'Modifier le rendez-vous du personnage';

  @override
  String get role_agreement_edit_datetime =>
      'Touchez pour modifier la date et l’heure';

  @override
  String get role_agreement_keep_time => 'Conserver l’heure initiale';

  @override
  String get role_agreement_time_updated => 'Heure du rendez-vous mise à jour';

  @override
  String get role_agreement_delete_title =>
      'Supprimer le rendez-vous du personnage ?';

  @override
  String get role_agreement_delete_note =>
      'Les rappels non envoyés seront aussi annulés. La suppression est irréversible.';

  @override
  String get role_agreement_deleted => 'Rendez-vous du personnage supprimé';

  @override
  String get role_agreement_sign_in =>
      'Connectez-vous pour voir les rendez-vous du personnage';

  @override
  String role_agreement_load_error(String error) {
    return 'Impossible de charger les rendez-vous : $error';
  }

  @override
  String get role_agreement_empty =>
      'Aucun rendez-vous du personnage pour le moment';

  @override
  String get role_agreement_empty_note =>
      'Convenez d’une heure de rappel dans le chat libre du personnage et confirmez-la. Le rendez-vous apparaîtra ici.';

  @override
  String get role_agreement_incoming => 'Appel du personnage';

  @override
  String get role_agreement_reminder => 'Rappel par message';

  @override
  String get role_agreement_no_content => 'Aucun détail du rendez-vous';

  @override
  String get role_agreement_charge_note =>
      'Confirmez les 20 fleurs avant de répondre ; aucun débit sans réponse.';

  @override
  String get role_agreement_time_pending => 'Heure à confirmer';

  @override
  String get role_agreement_status_scheduled => 'Prévu';

  @override
  String get role_agreement_status_pending => 'Rappel en attente d’activation';

  @override
  String get role_agreement_status_missed => 'Manqué';

  @override
  String get role_agreement_status_ringing => 'En attente de réponse';

  @override
  String get role_agreement_status_accepted => 'En appel';

  @override
  String get role_agreement_status_refunded =>
      'Échec de connexion (fleurs remboursées)';

  @override
  String get role_agreement_status_delivery_failed =>
      'Échec de l’envoi de la notification';

  @override
  String get role_agreement_status_dnd => 'Non envoyé pendant Ne pas déranger';

  @override
  String role_agreement_status_unknown(String status) {
    return 'Statut : $status';
  }

  @override
  String get role_agreement_status_completed => 'Terminé';

  @override
  String get role_agreement_status_cancelled => 'Annulé';

  @override
  String get ui_sign_in_again => 'Reconnectez-vous puis réessayez.';

  @override
  String world_regenerate_insufficient(int price) {
    return 'Fleurs insuffisantes. La régénération coûte $price fleurs.';
  }

  @override
  String world_regenerate_paid_confirm(int price) {
    return 'Les 3 régénérations gratuites du jour sont épuisées. Le mode initial coûte $price fleurs. Continuer ?';
  }

  @override
  String world_mode_cost_success(int price) {
    return '$price fleurs par réponse réussie';
  }

  @override
  String get world_photo_unavailable =>
      'L’IA du monde ne prend pas encore en charge les photos. Aucune photo ne sera envoyée ni aucune fleur déduite avant que l’API média soit prête.';

  @override
  String world_character_state(String name) {
    return '$name · État du personnage';
  }

  @override
  String world_delete_segment_confirm(String speaker) {
    return 'Supprimer uniquement ce passage de « $speaker » ? Les autres personnages et la narration seront conservés. Action irréversible.';
  }

  @override
  String world_delete_selected_confirm(int count) {
    return 'Supprimer les $count passages sélectionnés ? Les personnages et la narration non sélectionnés resteront. Action irréversible.';
  }

  @override
  String world_screenshot_title(String name) {
    return 'Moments privilégiés avec $name';
  }

  @override
  String world_selected_count(int count) {
    return '$count passages sélectionnés (vous pouvez en ajouter)';
  }

  @override
  String get world_regenerate_tooltip =>
      'Régénérer (3 fois gratuites par jour, puis selon le mode)';

  @override
  String get world_continue_tooltip =>
      'Continuer la réponse (coût du mode actuel)';

  @override
  String world_retry_after_back(String error) {
    return '$error\nRevenez en arrière et réessayez.';
  }

  @override
  String get world_brand_footer => 'Lianlian Shiguang · Monde ouvert';

  @override
  String get activity_daily_checkin => 'Connexion quotidienne à l’événement';

  @override
  String get activity_daily_note =>
      'Connectez-vous chaque jour pour les récompenses (réinitialisation à 00:00, heure de Taïwan).';

  @override
  String activity_checkin_success(int amount, String reward) {
    return 'Connexion réussie ! Vous avez reçu $amount $reward !';
  }

  @override
  String get activity_checkin_failed =>
      'Échec de la connexion. Réessayez plus tard.';

  @override
  String get activity_checkin_closed =>
      'La connexion à l’événement est indisponible actuellement';

  @override
  String get activity_checkin_login =>
      'Connectez-vous pour obtenir les récompenses de connexion';

  @override
  String get activity_checkin_load_failed =>
      'Impossible de charger l’historique de connexion';

  @override
  String activity_today_reward(String reward) {
    return 'Récompense du jour : $reward';
  }

  @override
  String activity_checkin_days(int days) {
    return 'Jours de connexion cumulés : $days';
  }

  @override
  String get activity_checkin_claim => 'Récupérer la récompense du jour';

  @override
  String get creator_monthly_combined_note =>
      'Publiez 3 personnages ou mondes au total pour recevoir 300 fleurs.';

  @override
  String creator_monthly_breakdown(int characters, int worlds) {
    return 'Personnages publics : $characters · Mondes publics : $worlds';
  }

  @override
  String creator_monthly_progress(int count) {
    return 'Œuvres publiques ce mois : $count / 3';
  }

  @override
  String get creator_monthly_claim => 'Recevoir 300 fleurs';

  @override
  String get creator_monthly_count_rule =>
      'Les personnages et mondes publics sont comptés ensemble. Chaque œuvre compte une fois ; les œuvres privées ou non publiées sont exclues.';

  @override
  String get creator_monthly_verify_note =>
      'Après 3 œuvres publiques, recevez 300 fleurs ; le serveur vérifie le statut de la récompense.';

  @override
  String get role_agreement_tab_memo => 'Mes notes';

  @override
  String get role_agreement_tab_appointments => 'Rendez-vous du personnage';

  @override
  String get role_agreement_notice_call =>
      'Rendez-vous Shiguang · Appel du personnage';

  @override
  String get role_agreement_notice_reminder => 'Rappel du rendez-vous Shiguang';

  @override
  String get role_agreement_notice_due => 'L’heure du rendez-vous est arrivée';

  @override
  String get role_agreement_notice_view_call => 'Voir l’appel';

  @override
  String get role_agreement_notice_view_reminder => 'Voir le rappel';

  @override
  String creator_monthly_remaining(int count) {
    return 'Encore $count œuvres publiques';
  }

  @override
  String get limited_memory_character_partial_failure =>
      'Certains personnages n’ont pas été chargés. Tirez vers le bas pour actualiser.';

  @override
  String get limited_memory_character_prompt =>
      'Choisissez un personnage avec qui vous avez discuté pour créer un souvenir de l’événement.';

  @override
  String limited_memory_character_searching(int checked, int total) {
    return 'Recherche des personnages déjà rencontrés… $checked / $total';
  }

  @override
  String get limited_memory_character_public_chatted =>
      'Personnages publics déjà rencontrés';

  @override
  String get limited_memory_character_chat_first =>
      'Discutez d’abord avec un personnage que vous aimez, puis créez un souvenir exclusif.';

  @override
  String get limited_memory_character_chatted => 'Personnages déjà rencontrés';

  @override
  String get social_promotion_invite_title =>
      'Votre œuvre est désormais publique !';

  @override
  String get social_promotion_invite_body =>
      'Envie de faire découvrir votre œuvre à davantage de joueurs ? Nous pouvons la promouvoir gratuitement !';

  @override
  String get social_promotion_invite_later => 'Une autre fois';

  @override
  String get social_promotion_invite_accept => 'Demander une promotion';

  @override
  String get social_promotion_unsupported_format =>
      'Format non pris en charge. Choisissez JPG, PNG, WEBP, MP4 ou MOV.';

  @override
  String get social_promotion_media_limit =>
      'Images : 10 Mo max. ; vidéos : 50 Mo max.';

  @override
  String get social_promotion_media_size_invalid =>
      'La taille du fichier ne respecte pas les limites.';

  @override
  String get social_promotion_incomplete =>
      'Renseignez le texte, le média, le nom et l’identifiant du créateur, puis acceptez l’autorisation.';

  @override
  String get social_promotion_submitted =>
      'Demande de promotion envoyée. Merci pour votre création !';

  @override
  String get social_promotion_title => 'Programme de promotion officiel';

  @override
  String get social_promotion_hero_title =>
      'Faites découvrir votre œuvre à davantage de personnes';

  @override
  String get social_promotion_hero_subtitle =>
      'Chaque création mérite d’être découverte.';

  @override
  String get social_promotion_intro =>
      'Merci d’avoir créé une histoire unique dans Lianlian Shiguang ! Pour bénéficier d’une promotion officielle gratuite, envoyez un texte et un média. Votre nom et votre identifiant de créateur seront ajoutés automatiquement à la fin.';

  @override
  String get social_promotion_no_works =>
      'Aucune œuvre publique éligible. Publiez d’abord un personnage ou un monde.';

  @override
  String get social_promotion_work => 'Œuvre à promouvoir';

  @override
  String get social_promotion_world => 'Monde';

  @override
  String get social_promotion_published => 'Promotion terminée';

  @override
  String get social_promotion_pending => 'Envoyée · En attente de validation';

  @override
  String get social_promotion_return_reason => 'Motif du retour : ';

  @override
  String get social_promotion_incomplete_previous =>
      'Votre demande précédente est incomplète. Sélectionnez à nouveau le média et envoyez-la.';

  @override
  String get social_promotion_caption => 'Texte promotionnel';

  @override
  String get social_promotion_caption_hint =>
      'Présentez votre personnage ou votre monde aux joueurs.';

  @override
  String get social_promotion_not_set => 'Non renseigné';

  @override
  String get social_promotion_creator_id => 'ID du créateur';

  @override
  String get social_promotion_appended =>
      'Ajout automatique à la fin du texte, sans saisie supplémentaire.';

  @override
  String get social_promotion_identity_required =>
      'Renseignez d’abord votre pseudo et votre ID de joueur dans le profil.';

  @override
  String get social_promotion_media => 'Média promotionnel';

  @override
  String get social_promotion_video => 'Vidéo';

  @override
  String get social_promotion_image => 'Image';

  @override
  String get social_promotion_preview => 'Aperçu du média';

  @override
  String get social_promotion_preview_unavailable =>
      'Cet appareil ne peut pas afficher l’aperçu, mais vous pouvez téléverser le fichier original.';

  @override
  String get social_promotion_preview_original => 'Voir l’original';

  @override
  String get social_promotion_upload => 'Téléverser une image ou une vidéo';

  @override
  String get social_promotion_replace => 'Remplacer le média';

  @override
  String get social_promotion_format_limits =>
      'JPG / PNG / WEBP: 10 MB · MP4 / MOV: 50 MB';

  @override
  String get social_promotion_media_use => 'Utilisation de votre média';

  @override
  String get social_promotion_images_use =>
      'Images : nous ajouterons le titre du jeu Lianlian Shiguang, l’annonce du nouveau personnage ou monde et votre nom de créateur.';

  @override
  String get social_promotion_videos_use =>
      'Vidéos : votre œuvre originale reste inchangée. Le média servira à la promotion sur nos comptes Instagram et Threads officiels.';

  @override
  String get social_promotion_consent =>
      'Je confirme disposer des droits d’utilisation du média et j’autorise l’équipe officielle à utiliser le texte et le média soumis pour la promotion sur les réseaux sociaux décrite ci-dessus.';

  @override
  String get social_promotion_sending =>
      'Envoi en cours… Ne quittez pas cette page';

  @override
  String get social_promotion_submit => 'Envoyer la demande de promotion';

  @override
  String get social_promotion_footer =>
      'Gratuite · Facultative · Publication après validation officielle';

  @override
  String get social_promotion_studio_entry =>
      'Demander une promotion officielle gratuite';

  @override
  String social_promotion_load_failed(String error) {
    return 'Impossible de charger les œuvres : $error';
  }

  @override
  String social_promotion_status_failed(String error) {
    return 'Impossible de charger l’état de la demande : $error';
  }

  @override
  String social_promotion_select_failed(String error) {
    return 'Impossible de sélectionner le média : $error';
  }

  @override
  String social_promotion_submit_failed(String error) {
    return 'Impossible de terminer la demande : $error';
  }

  @override
  String get social_promotion_file_type => 'Image / vidéo';

  @override
  String get world_secret_required_field => 'Ce champ est obligatoire';

  @override
  String get world_secret_editor_explanation =>
      'Rédigez le contenu du chapitre secret. L’IA le compare d’abord aux événements réellement survenus dans l’histoire. Vous pouvez ajouter une condition de déblocage de secours, évaluée si le contenu ne suffit pas. Les deux nécessitent des preuves dans l’histoire.';

  @override
  String get world_secret_backup_condition =>
      'Condition de déblocage de secours (facultative)';

  @override
  String get world_secret_condition_hint =>
      'Le déblocage exige que la condition soit réellement remplie dans l’histoire ; des chiffres ou mots-clés seuls ne suffisent pas.';

  @override
  String get world_secret_locked_toast => 'Pas encore débloqué';

  @override
  String get world_secret_untitled => 'Chapitre sans titre';

  @override
  String world_secret_chapter_label(String number, String title) {
    return 'Chapitre $number · $title';
  }

  @override
  String world_secret_unlock_count(int unlocked, int total) {
    return 'Débloqués : $unlocked / $total';
  }

  @override
  String get call_realtime_status => 'Appel en direct en cours';

  @override
  String call_realtime_speaking(String name) {
    return '$name parle';
  }

  @override
  String call_realtime_unavailable(String name) {
    return '$name ne peut pas répondre pour le moment.';
  }

  @override
  String get role_agreement_no_reschedule_target =>
      'Aucun rendez-vous à venir à modifier. Créez-en un d’abord.';

  @override
  String get role_agreement_multiple_reschedule_targets =>
      'Plusieurs rendez-vous trouvés. Choisissez celui à modifier dans la liste.';

  @override
  String get role_agreement_reschedule_time_unknown =>
      'La nouvelle heure n’a pas pu être déterminée automatiquement. Choisissez la date et l’heure dans la fenêtre suivante.';

  @override
  String get role_agreement_lookup_failed =>
      'Impossible de charger les rendez-vous. Réessayez plus tard.';

  @override
  String get mail_reward_limited_frame => 'Cadre d’avatar exclusif';

  @override
  String get mail_reward_limited_sticker => 'Sticker exclusif';

  @override
  String get character_public_intro_description =>
      'Visible sur la fiche publique du personnage. Rédigez une présentation destinée aux joueurs.';

  @override
  String get character_public_intro_hint =>
      'Présentez le contexte, l’histoire du personnage et ce que les joueurs doivent savoir…';

  @override
  String get desktop_chat_select_room => 'Choisissez une conversation !';

  @override
  String get world_new_story_failed =>
      'Impossible de commencer une nouvelle histoire. Réessayez.';

  @override
  String creator_support_case_load_error(String error) {
    return 'Impossible de charger les demandes d’assistance des créateurs : $error';
  }

  @override
  String get legal_web_document_hint =>
      'Ouvrez le document officiel dans un nouvel onglet pour le lire intégralement.';

  @override
  String get legal_web_open_document => 'Ouvrir le document officiel';

  @override
  String get sharedWorkUnavailable =>
      'Cette œuvre est indisponible. Elle a peut-être été dépubliée ou la connexion a échoué.';

  @override
  String get sharedWorkCopyLink => 'Copier le lien';

  @override
  String get sharedWorkCopied => 'Lien de l’œuvre copié';

  @override
  String get sharedWorkCopyFailed => 'Impossible de copier le lien';

  @override
  String get sharedWorkSignIn =>
      'Connectez-vous pour commencer votre histoire !';

  @override
  String get sharedWorkEnterWorld => 'Entrer dans le monde';

  @override
  String get statusMasterLabelText => 'Activer la barre d’état';

  @override
  String get statusMasterDescriptionText =>
      'Inclut la barre d’état personnalisée du créateur. L’histoire continue même si elle est masquée.';

  @override
  String get worldModeSyncFailed =>
      'Le mode est enregistré sur cet appareil, mais la synchronisation entre appareils a échoué. Reconnectez-vous et sélectionnez-le à nouveau.';

  @override
  String get worldReplyUnconfirmed =>
      'Cette réponse n’a pas encore été confirmée.';

  @override
  String get worldReplyRetrySame =>
      'La nouvelle réponse n’est pas confirmée. Réessayez la même requête pour éviter un double débit de fleurs.';

  @override
  String get worldRoomMismatch =>
      'Les données du salon ne correspondent pas. Le chargement a été arrêté pour éviter d’afficher une autre histoire. Réessayez plus tard.';

  @override
  String get worldResetWait =>
      'Attendez la fin de la réponse en cours avant de réinitialiser la mémoire.';

  @override
  String get worldResetFailed =>
      'Impossible de réinitialiser la mémoire. Réessayez plus tard.';

  @override
  String get worldStatusSaveFailed =>
      'Impossible d’enregistrer les paramètres de la barre d’état. Réessayez plus tard.';

  @override
  String get worldProfileSynced =>
      'Votre profil de monde est synchronisé et sera utilisé lors du prochain échange avec l’IA.';

  @override
  String get sharedWorkStoryBegins => 'Votre histoire commence ici.';

  @override
  String get sharedWorkOpenApp => 'Ouvrir l’application Lianlian Shiguang';

  @override
  String get sharedWorkAndroidHint =>
      'Ouvrez l’œuvre dans l’application installée ou installez-la depuis Google Play.';

  @override
  String get sharedWorkGooglePlay => 'Ouvrir Google Play';

  @override
  String get sharedWorkDownloadApp =>
      'Télécharger l’application Lianlian Shiguang';

  @override
  String get sharedWorkReadFailed =>
      'Impossible de charger cette œuvre pour le moment. Réessayez plus tard.';

  @override
  String get memoryRoomNotCreated =>
      'Le salon de discussion n’a pas encore été créé. Impossible de charger les souvenirs.';

  @override
  String get memoryRoomOwnerMismatch =>
      'Le salon de discussion ne correspond pas au joueur ou au personnage actuel. Impossible de charger les souvenirs.';

  @override
  String get memoryProfileSyncing =>
      'Votre profil Shiguang est en cours de synchronisation. Retournez au salon de discussion puis ouvrez à nouveau cette page.';

  @override
  String get memoryProfileNotBound =>
      'Aucun profil Shiguang n’est associé à ce salon. Impossible de vérifier la portée des souvenirs.';

  @override
  String get memoryProfileUnverified =>
      'Impossible de vérifier le profil Shiguang actuel. Retournez au salon de discussion et sélectionnez-le à nouveau.';

  @override
  String worldFeaturePreviewNotice(String feature) {
    return '$feature n’est pas encore relié au serveur. Ceci est un aperçu de l’interface de discussion.';
  }

  @override
  String get worldSceneSendDraftFirst =>
      'Envoyez le message en cours avant de lancer une scène.';

  @override
  String worldDialogueSegmentsDeleted(int count) {
    return '$count segments de dialogue supprimés.';
  }

  @override
  String worldScreenshotContinued(String name) {
    return '$name (suite)';
  }

  @override
  String get worldScreenshotNoDialogue => 'Aucun dialogue à exporter.';

  @override
  String get worldScreenshotTooLong =>
      'Le dialogue sélectionné est trop long. Sélectionnez moins de segments et réessayez la capture.';

  @override
  String get worldScreenshotEncodeFailed =>
      'Échec de l’encodage de la capture d’écran longue.';

  @override
  String worldScreenshotShareFailed(String error) {
    return 'Impossible de partager la capture d’écran : $error';
  }

  @override
  String get creator_unique_players_v1 => 'Joueurs uniques';

  @override
  String get creator_unique_players_scope_v1 =>
      'Compte les comptes distincts ayant réussi un chat depuis le début du suivi, hors créateur et données antérieures.';

  @override
  String get creator_scene_background_label => 'Contexte narratif (facultatif)';

  @override
  String get creator_scene_background_hint =>
      'Décrivez la chronologie, les antécédents, événements, relations et indices de cette scène.';

  @override
  String get creator_scene_background_note =>
      'Modifiable par le créateur et utilisé par l’IA, sans affichage direct au joueur. Le récit peut révéler ces détails ; ne saisissez pas de données personnelles réelles ni confidentielles.';

  @override
  String get creator_scene_background_retry =>
      'Échec du chargement. Réessayer.';

  @override
  String get creator_scene_background_too_long => '6 000 caractères maximum.';

  @override
  String get shiguang_guide_title => 'Guide Shiguang';

  @override
  String get shiguang_guide_view => 'Voir le guide';

  @override
  String get shiguang_guide_skip => 'Passer';

  @override
  String get shiguang_guide_back => 'Retour';

  @override
  String get shiguang_guide_next => 'Suivant';

  @override
  String get shiguang_guide_done => 'Terminer';

  @override
  String get shiguang_guide_library_intro =>
      'Choisissez une fonction pour revoir son guide. Votre progression est conservée.';

  @override
  String shiguang_guide_step_count(int count) {
    return '$count étapes';
  }

  @override
  String get shiguang_guide_notice_title =>
      'Le guide Shiguang est disponible !';

  @override
  String get shiguang_guide_notice_body =>
      'Retrouvez les guides de chaque fonction à tout moment dans les paramètres.';

  @override
  String get shiguang_guide_notice_dismiss => 'Compris';

  @override
  String get shiguang_guide_notice_open => 'Ouvrir le guide';

  @override
  String get shiguang_guide_topic_home => 'Accueil et découverte';

  @override
  String get shiguang_guide_topic_chat => 'Chat des personnages';

  @override
  String get shiguang_guide_topic_chatSettings =>
      'Paramètres du chat et mémoire';

  @override
  String get shiguang_guide_topic_world => 'Monde ouvert';

  @override
  String get shiguang_guide_topic_agreement => 'Rendez-vous Shiguang';

  @override
  String get shiguang_guide_topic_affection => 'Affinité';

  @override
  String get shiguang_guide_topic_moments => 'Fil des moments';

  @override
  String get shiguang_guide_topic_event => 'Événements';

  @override
  String get shiguang_guide_topic_shop => 'Boutique de l’événement';

  @override
  String get shiguang_guide_topic_character => 'Création de personnages';

  @override
  String get shiguang_guide_topic_worldCreate => 'Création de mondes';

  @override
  String get shiguang_guide_topic_profile => 'Profil et collections';

  @override
  String get shiguang_guide_step_1_title => 'Trouver un personnage';

  @override
  String get shiguang_guide_step_1_body =>
      'Explorez les recommandations et rencontres, recherchez ou enregistrez des œuvres. Les mondes ouverts ont leur propre univers et plusieurs personnages.';

  @override
  String get shiguang_guide_step_2_title => 'Fleurs quotidiennes et annonces';

  @override
  String get shiguang_guide_step_2_body =>
      'Consultez les tâches du jour, les récompenses de connexion et la boîte aux lettres. Les événements et annonces peuvent proposer des nouveautés temporaires.';

  @override
  String get shiguang_guide_step_3_title => 'Changer de mode de chat';

  @override
  String get shiguang_guide_step_3_body =>
      'La flèche à côté du mode permet de choisir Discussion, Histoire, Immersif ou Résonance. Le coût est indiqué dans le menu.';

  @override
  String get shiguang_guide_step_4_title => 'Régénérer ou continuer';

  @override
  String get shiguang_guide_step_4_body =>
      'Régénérer réécrit la dernière réponse de l’IA ; Continuer fait avancer le récit. Vérifiez le coût et les utilisations gratuites.';

  @override
  String get shiguang_guide_step_5_title => 'Gérer les messages';

  @override
  String get shiguang_guide_step_5_body =>
      'Appuyez longuement sur un message ou ouvrez son menu web pour le modifier, le supprimer ou le partager. La suppression peut affecter le récit.';

  @override
  String get shiguang_guide_step_6_title => 'Autres outils du chat';

  @override
  String get shiguang_guide_step_6_body =>
      'Le menu supérieur droit et la boîte à outils contiennent l’historique, la mémoire, le profil du joueur et les statuts. Retrouvez les guides dans les paramètres.';

  @override
  String get shiguang_guide_step_7_title => 'Votre profil de joueur';

  @override
  String get shiguang_guide_step_7_body =>
      'Choisissez un profil dans les outils du chat pour préciser votre nom, identité et contexte. Chaque salon peut avoir son propre profil.';

  @override
  String get shiguang_guide_step_8_title => 'Statuts et mémoire';

  @override
  String get shiguang_guide_step_8_body =>
      'Activez les champs de statut souhaités. Ceux du créateur dépendent de l’œuvre. Mémoire et résumés favorisent la continuité, mais l’IA peut se tromper.';

  @override
  String get shiguang_guide_step_9_title => 'Quatre modes du monde';

  @override
  String get shiguang_guide_step_9_body =>
      'Utilisez la flèche supérieure pour choisir Histoire, Immersion, Résonance ou Interaction. Consultez le coût dans le menu.';

  @override
  String get shiguang_guide_step_10_title => 'Interagir avec les personnages';

  @override
  String get shiguang_guide_step_10_body =>
      'Interagissez avec les personnages principaux et les PNJ selon les règles du monde. Précisez à qui vous parlez et où vous allez.';

  @override
  String get shiguang_guide_step_11_title => 'Temps et statuts du récit';

  @override
  String get shiguang_guide_step_11_body =>
      'Utilisez des indications claires comme « le lendemain matin ». Le créateur peut définir les statuts ; signalez les incohérences avec leur contexte.';

  @override
  String get shiguang_guide_step_12_title =>
      'Mémoire et conversations du monde';

  @override
  String get shiguang_guide_step_12_body =>
      'Le menu supérieur droit propose résumés, relations, mémoire et historique. Régénérer et Continuer se trouvent près de la saisie.';

  @override
  String get shiguang_guide_step_13_title => 'Rendez-vous Shiguang';

  @override
  String get shiguang_guide_step_13_body =>
      'Les personnages et modes compatibles permettent de planifier des appels ou des demandes du quotidien. Confirmez l’heure et les détails à l’écran.';

  @override
  String get shiguang_guide_step_14_title => 'Appels et notifications';

  @override
  String get shiguang_guide_step_14_body =>
      'Vérifiez les autorisations d’appel et de notification. La disponibilité dépend de l’appareil, du système et du personnage. Consultez l’historique des appels manqués.';

  @override
  String get shiguang_guide_step_15_title =>
      'Affinité et récompenses exclusives';

  @override
  String get shiguang_guide_step_15_body =>
      'L’affinité apparaît en haut du chat. Les interactions et paramètres peuvent débloquer des images exclusives, accessibles dans le menu du personnage.';

  @override
  String get shiguang_guide_step_16_title => 'Fil des moments';

  @override
  String get shiguang_guide_step_16_body =>
      'Explorez les conversations publiques et les publications de personnages. Recherchez, enregistrez et interagissez avec les options disponibles.';

  @override
  String get shiguang_guide_step_17_title => 'Vérifier avant de partager';

  @override
  String get shiguang_guide_step_17_body =>
      'Vérifiez les messages sélectionnés et leur visibilité avant publication. Ne partagez pas de données personnelles ni de messages privés.';

  @override
  String get shiguang_guide_step_18_title => 'Dates de l’événement';

  @override
  String get shiguang_guide_step_18_body =>
      'Consultez les dates et les règles. Les délais des tâches et des échanges peuvent différer ; référez-vous à l’annonce.';

  @override
  String get shiguang_guide_step_19_title => 'Connexion et tâches';

  @override
  String get shiguang_guide_step_19_body =>
      'Si des tâches ou une connexion quotidienne sont proposées, remplissez les conditions puis réclamez les récompenses. Les réinitialisations suivent les règles de l’événement.';

  @override
  String get shiguang_guide_step_20_title => 'Monnaie et boutique';

  @override
  String get shiguang_guide_step_20_body =>
      'La monnaie d’événement peut différer des fleurs ordinaires. Si une boutique est disponible, vérifiez les prix et limites d’échange.';

  @override
  String get shiguang_guide_step_21_title => 'Échanger des objets exclusifs';

  @override
  String get shiguang_guide_step_21_body =>
      'Vérifiez le solde, le prix, la limite et la date limite avant de confirmer. L’utilisation dépend du type d’objet.';

  @override
  String get shiguang_guide_step_22_title => 'Créer un personnage';

  @override
  String get shiguang_guide_step_22_body =>
      'Définissez les informations, la personnalité, le passé, l’ouverture et la première réplique. Des détails clairs favorisent la cohérence.';

  @override
  String get shiguang_guide_step_23_title => 'Personnaliser les réponses';

  @override
  String get shiguang_guide_step_23_body =>
      'Décrivez les champs de statut fixes et leurs conditions d’affichage. Les pensées de plusieurs personnages peuvent être séparées par ligne ou suivre votre format.';

  @override
  String get shiguang_guide_step_24_title => 'Tester avant publication';

  @override
  String get shiguang_guide_step_24_body =>
      'Testez le dialogue et les réglages avant d’enregistrer ou de publier. Ne publiez que des œuvres et ressources originales dont vous détenez les droits.';

  @override
  String get shiguang_guide_step_25_title => 'Définir les règles du monde';

  @override
  String get shiguang_guide_step_25_body =>
      'Précisez l’époque, les règles et le contexte du récit. La présentation publique et les paramètres complets ont des fonctions différentes.';

  @override
  String get shiguang_guide_step_26_title => 'Personnages et PNJ';

  @override
  String get shiguang_guide_step_26_body =>
      'Créez les personnages principaux et les PNJ dans l’onglet dédié. Précisez les noms, personnalités et relations pour éviter les confusions.';

  @override
  String get shiguang_guide_step_27_title => 'Récit, secrets et statuts';

  @override
  String get shiguang_guide_step_27_body =>
      'Définissez l’ouverture, la première réplique, les statuts et chapitres secrets. Ne placez pas de secrets conditionnels dans la description publique. Vérifiez contenu et visibilité.';

  @override
  String get shiguang_guide_step_28_title => 'Décoration et collections';

  @override
  String get shiguang_guide_step_28_body =>
      'Gérez votre profil, thèmes et décorations obtenues depuis le profil et les paramètres. Les fonds de chat et collections ont leurs propres accès.';

  @override
  String get shiguang_guide_step_29_title => 'Revoir les guides';

  @override
  String get shiguang_guide_step_29_body =>
      'Paramètres → Guide Shiguang permet de revoir les guides sans effacer les étapes terminées.';

  @override
  String get shiguang_guide_choose_chat =>
      'Choisissez un personnage et ouvrez sa conversation pour poursuivre le guide.';

  @override
  String get shiguang_guide_choose_world =>
      'Choisissez un monde et entrez dans son histoire pour poursuivre le guide.';

  @override
  String get shiguang_guide_choose_event =>
      'Ouvrez un événement en cours depuis l’accueil. S’il n’y en a pas, réessayez lorsqu’un événement commence.';
}
