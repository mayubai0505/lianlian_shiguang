// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get settingsTitle => 'Configuración';

  @override
  String get changeTheme => 'Cambiar color del tema';

  @override
  String get feedback => 'Comentarios y sugerencias';

  @override
  String get changeLanguage => 'Cambiar idioma';

  @override
  String get allFriendsTitle => 'Todos los amigos';

  @override
  String get noFriendsMessage => 'Todavía no tienes ningún amigo.';

  @override
  String get unknownCharacter => 'Personaje desconocido';

  @override
  String errorLoadingFriends(String error) {
    return 'Se produjo un error al cargar la lista de amigos: $error';
  }

  @override
  String get tagGentle => 'Amable';

  @override
  String get tagCheerful => 'Alegre';

  @override
  String get tagLively => 'Animado';

  @override
  String get tagMischievous => 'Travieso';

  @override
  String get tagRichYoungLady => 'Joven Dama Rica';

  @override
  String get tagRichYoungMaster => 'Joven Señor Rico';

  @override
  String get tagWealthyFamily => 'Familia Rica';

  @override
  String get tagScheming => 'Intrigante';

  @override
  String get tagPossessive => 'Posesivo';

  @override
  String get tagParanoid => 'Paranoico';

  @override
  String get tagPersistent => 'Persistente';

  @override
  String get tagUncle => 'Tío';

  @override
  String get tagAuntie => 'Tía';

  @override
  String get tagSeniorSister => 'Hermana Mayor';

  @override
  String get tagJuniorBrother => 'Hermano Menor';

  @override
  String get tagHandsome => 'Guapo';

  @override
  String get tagStunning => 'Impresionante';

  @override
  String get tagContrast => 'Contraste';

  @override
  String get tagFlirty => 'Coqueto';

  @override
  String get tagAgeGap => 'Brecha de Edad';

  @override
  String get userNotFoundError => 'Usuario no encontrado';

  @override
  String get imageDataMismatchError =>
      'Los datos de la imagen no coinciden, por favor, vuelva a seleccionar la imagen.';

  @override
  String get createCharacterTitle => 'Crear personaje';

  @override
  String get charAlbumTitle =>
      'Álbum del personaje (La primera imagen es el avatar principal)';

  @override
  String get charNameLabel => 'Nombre del personaje:';

  @override
  String get charDescSection => 'Descripción del personaje:';

  @override
  String get charAgeLabel => 'Edad:';

  @override
  String get charJobLabel => 'Profesión:';

  @override
  String get charBirthdayLabel => 'Cumpleaños:(MMDD)';

  @override
  String get charGenderLabel => 'Género ';

  @override
  String get genderNotSelected => 'No seleccionado';

  @override
  String get genderMale => 'Hombre';

  @override
  String get genderFemale => 'Mujer';

  @override
  String get genderOther => 'Otro';

  @override
  String get charHeightLabel => 'Altura:(cm)';

  @override
  String get charAppearanceLabel => 'Descripción de la apariencia:';

  @override
  String get charPersonalityTagsSection => 'Etiquetas de personalidad';

  @override
  String get charOtherPersonalityTagsHint =>
      'Otras etiquetas de personalidad...';

  @override
  String get otherSectionTitle => 'Otro';

  @override
  String get charLikesLabel =>
      'Cosas que le gustan:(ejemplo: pastel de fresa, gatos, días lluviosos)';

  @override
  String get charDislikesLabel =>
      'Cosas que le disgustan:(ejemplo: melón amargo, lugares ruidosos)';

  @override
  String get charSecretsLabel =>
      'Pequeños secretos desconocidos: (ejemplo: en realidad está perdido en el camino)';

  @override
  String get charMannerismsSection => 'Modales y gestos';

  @override
  String get charToneLabel =>
      'Tono y estilo de habla: (ejemplo: distante con extraños)';

  @override
  String get charDialogueExampleLabel =>
      'Ejemplo de diálogo: (Jugador: Eres muy amable! Personaje: ...Oh.)';

  @override
  String get charBackgroundSection => 'Trasfondo del personaje:';

  @override
  String get charBackgroundHint =>
      'Escriba la historia de fondo del personaje (máximo 2500 caracteres)';

  @override
  String get charStoryStartSection => 'Inicio de la historia:';

  @override
  String get charStoryStartHint =>
      'Escriba la trama del personaje (máximo 2500 caracteres)';

  @override
  String get charStorySummaryLabel =>
      'Resumen de la historia (máximo 50 caracteres, se mostrará en la tarjeta de encuentro)';

  @override
  String get charExtraInfoSection => 'Información adicional del personaje:';

  @override
  String get charExtraInfoHint => 'Escriba contenido adicional...';

  @override
  String get charPublicToggleLabel =>
      'Hacer público para que otros jugadores puedan jugar con él?';

  @override
  String get yes => 'Sí';

  @override
  String get no => 'No';

  @override
  String get createButton => 'Crear';

  @override
  String get saveButton => 'Guardar';

  @override
  String get cancelButton => 'Cancelar';

  @override
  String get exitCreationTitle =>
      'Va a salir de la pantalla de creación de personaje';

  @override
  String get saveDraftPrompt => '¿Necesita guardar como borrador?';

  @override
  String get draftNeeded => 'Sí';

  @override
  String get draftNotNeeded => 'No';

  @override
  String get editExtraInfoTitle => 'Editar contenido adicional';

  @override
  String get nameAndAvatarError =>
      '¡Por favor, escriba el nombre del personaje y suba al menos un avatar!';

  @override
  String get savingStatus => 'Guardando...';

  @override
  String get uploadingImagesStatus => 'Subiendo imágenes...';

  @override
  String get maxImagesError => 'Solo se puede subir un máximo de 10 imágenes.';

  @override
  String get uploadingImagesStatusShort => 'Procesando imágenes...';

  @override
  String get savingCharacterData => 'Guardando datos del personaje...';

  @override
  String characterCreatedSuccess(String charName) {
    return '¡Personaje \"$charName\" creado!';
  }

  @override
  String get uploadImageTimeoutError =>
      'Error al crear el personaje: el tiempo de carga de la imagen ha expirado, por favor, compruebe su conexión a internet.';

  @override
  String createCharacterGenericError(String error) {
    return 'Error al crear el personaje: $error';
  }

  @override
  String get settingsSectionAppearance => 'Apariencia y contenido';

  @override
  String get settingsSectionAccount => 'Gestión de cuenta y contenido';

  @override
  String get settingsSectionAbout => 'Acerca de nosotros';

  @override
  String get accountManagement => 'Gestión de la cuenta';

  @override
  String get userId => 'ID:';

  @override
  String get authMethodGoogle => 'Google';

  @override
  String get authMethodUnknown => 'Desconocido';

  @override
  String get userIdCopied =>
      'El ID de usuario se ha copiado en el portapapeles';

  @override
  String get characterManagement => 'Gestión de personajes';

  @override
  String get viewBlockedCharacters => 'Ver personajes bloqueados';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get termsOfService => 'Términos de servicio';

  @override
  String get logoutButton => 'Cerrar sesión';

  @override
  String get logoutDialogTitle => '¿Quiere cerrar sesión?(´;ω;`)';

  @override
  String get logoutDialogActionCancel => 'Me equivoqué';

  @override
  String get logoutDialogActionConfirm => 'Confirmar';

  @override
  String get logoutSuccessSnackbar => '¡Ok! Te esperaré de vuelta(´∀` )';

  @override
  String get deleteAccountButton => 'Eliminar cuenta';

  @override
  String get deleteAccountDialogTitle =>
      '¿Está seguro de que desea eliminar esta cuenta?இдஇ';

  @override
  String get deleteAccountDialogContent =>
      'Esta acción no se puede deshacer, ¡todos los datos se eliminarán de forma permanente!';

  @override
  String get deleteAccountDialogActionCancel => 'No, no quiero eliminarla';

  @override
  String get deleteAccountDialogActionConfirm => 'Confirmar';

  @override
  String get deleteAccountSuccessSnackbar =>
      'La cuenta ha sido eliminada con éxito.';

  @override
  String get appDisclaimer =>
      'Los personajes y escenarios del juego son ficticios. ¡Por favor, no los traslades a la realidad!';

  @override
  String appVersion(String version) {
    return 'Versión de la aplicación: $version';
  }

  @override
  String get dialogTitleHint => 'Sugerencia';

  @override
  String get completeProfilePrompt =>
      '¡Por favor, edite su perfil para completar su información primero!';

  @override
  String get goToEdit => 'Ir a Editar';

  @override
  String get later => 'Más tarde';

  @override
  String chattingWith(String friendName) {
    return 'Chateando con $friendName';
  }

  @override
  String chatContentWith(String friendName) {
    return 'Contenido del chat con $friendName';
  }

  @override
  String get chatInputHint => 'Escribe un mensaje...';

  @override
  String get characterNotFoundError => 'Datos del personaje no encontrados';

  @override
  String errorLoadingCharacterDetails(String errorDetails) {
    return 'Error al cargar los detalles del personaje: $errorDetails';
  }

  @override
  String get charInitialRelationshipLabel => 'Relación inicial';

  @override
  String get relationship_childhood_friend => 'Amigos de la infancia';

  @override
  String get relationship_senior_junior => 'Compañeros de clase mayor/menor';

  @override
  String get relationship_bickering_couple => 'Pareja de riñas';

  @override
  String get relationship_colleagues => 'Colegas de trabajo';

  @override
  String get relationship_other => 'Otro (por favor, ingrese manualmente)';

  @override
  String get chatModeDaily => 'Modo Diario';

  @override
  String get chatModeStory => 'Modo Historia';

  @override
  String get chatModeImmersive => 'Modo Inmersivo';

  @override
  String get chatModeGemini => 'Compañero de Vida';

  @override
  String get announcement_new => 'Nuevo Anuncio';

  @override
  String get mail_notification =>
      '¡Ha llegado una nueva Carta del Tiempo! ¡Ve a revisar el Pergamino ahora!';

  @override
  String get customer_service_reply => 'Respuesta de Atención al Cliente';

  @override
  String get system_announcement => 'Anuncio del Sistema';

  @override
  String get empty_announcement => 'No hay anuncios en este momento.';

  @override
  String get untitled => 'Sin título';

  @override
  String get no_content => 'Sin contenido';

  @override
  String get privacy_policy_title =>
      'Política de Privacidad de Lianlian Shiguang';

  @override
  String get privacy_policy_date => 'Última actualización: 10 de abril de 2026';

  @override
  String get privacy_policy_body =>
      'Política de Privacidad de \"Lianlian Shiguang\"\nÚltima actualización: 10 de abril de 2026\n\nBienvenido a \"Lianlian Shiguang\" (en adelante, \"el Servicio\"). Valoramos profundamente su privacidad. Esta política explica cómo recopilamos, usamos y protegemos su información personal.\n\n1. Información de la cuenta:\nInicio de sesión de terceros: Al iniciar sesión a través de Google, Facebook o Apple, recopilamos su Firebase UID, correo electrónico y apodo público.\nRegistro por correo electrónico: Recopilamos su dirección de correo electrónico. Su contraseña se gestiona mediante el cifrado de Firebase; el equipo de desarrollo no puede acceder a su contraseña original.\n\nDatos de interacción: Para que los personajes de IA tengan memoria continua, almacenamos sus registros de conversación y el contenido que escribe para los personajes.\n\nInformación del dispositivo: Incluye el modelo del dispositivo, versión del SO e identificador único para la optimización del sistema.\n\n2. Uso de la información:\nMejora de la IA: Optimizamos la calidad de las respuestas y la coherencia de la personalidad.\nOperaciones del servicio: Procesamiento de recargas de puntos y verificación de identidad.\nSeguridad: Monitoreo de comportamientos maliciosos.\n\n3. Cooperación técnica:\nEl servicio utiliza Google Cloud / Firebase para almacenamiento y OpenRouter / xAI / Meta para lógica de IA.\nNota: No vendemos sus registros de conversación a anunciantes.\n\n4. Almacenamiento y eliminación:\nSus datos se almacenan de forma segura en la nube. Puede solicitar la eliminación permanente de su cuenta en cualquier momento.';

  @override
  String get terms_title => 'Términos de uso';

  @override
  String get terms_date => 'Última actualización: 10 de abril de 2026';

  @override
  String get terms_body =>
      'Términos de Servicio de \"Lianlian Shiguang\"\nÚltima actualización: 10 de abril de 2026\n\nLea atentamente estos términos antes de usar el Servicio. El uso del mismo implica su aceptación:\n\n1. Naturaleza del servicio:\nInteracción no humana: Todas las respuestas son generadas por IA y no representan la opinión de los creadores.\nRiesgos narrativos: La IA puede generar contenido ficticio o inexacto.\n\n2. Puntos virtuales:\nNaturaleza: Los puntos son bienes virtuales y no son reembolsables una vez consumidos.\nCostos: Los estándares de consumo varían según los costos operativos de la IA.\n\n3. Conducta del usuario:\nProhibiciones: No generar contenido violento o ilegal. No realizar ingeniería inversa al sistema.\n\n4. Propiedad intelectual:\nContenido original: Los nombres de personajes (como Cheng An), tramas y lógica pertenecen al equipo de desarrollo.\nIA y Terceros: Las imágenes de IA tienen licencia comercial. Los iconos pertenecen a sus respectivos proveedores (Google, Apple).\n\n5. Terminación:\nEl incumplimiento de estas normas puede resultar en la suspensión de la cuenta sin previo aviso.';

  @override
  String get login_required => 'Por favor, inicia sesión primero';

  @override
  String get cloud_character_mgmt => 'Gestión de personajes en la nube';

  @override
  String get connection_error => 'Error de conexión';

  @override
  String get no_characters_met => '¡Aún no has conocido a ningún personaje!';

  @override
  String get status_paused => 'Estado: Contacto pausado';

  @override
  String get status_in_progress => 'Estado: En progreso';

  @override
  String get unblock => 'Desbloquear';

  @override
  String get block => 'Bloquear';

  @override
  String get confirm_block_title => '¿Confirmar bloqueo?';

  @override
  String block_warning_msg(String charName) {
    return 'Después de bloquear, temporalmente no recibirás mensajes de $charName.';
  }

  @override
  String get think_again => 'Pensarlo mejor';

  @override
  String get confirm_block_btn => 'Confirmar bloqueo';

  @override
  String get no_char_info =>
      'Sin información detallada de este personaje aún...';

  @override
  String get private_mailbox => 'Buzón privado';

  @override
  String get user_info_not_found => 'Información de usuario no encontrada';

  @override
  String get load_failed => 'Error al cargar, inténtalo de nuevo';

  @override
  String get empty_mailbox => 'El buzón está vacío~';

  @override
  String get system_notification => 'Notificación del sistema';

  @override
  String get interaction_records => 'Historial de interacción';

  @override
  String get liked_content => 'Contenido que te gusta';

  @override
  String get my_favorites => 'Mis favoritos';

  @override
  String get login_to_view_records => 'Inicia sesión para ver el historial';

  @override
  String get no_likes_yet => '¡Aún no te ha gustado ninguna publicación!';

  @override
  String get empty_favorites =>
      'Tu carpeta de favoritos está vacía, ¡ve al vestíbulo!';

  @override
  String get theme_sakura_pink => 'Rosa Sakura';

  @override
  String get theme_ocean_blue => 'Azul Océano';

  @override
  String get theme_sunset_orange => 'Naranja Atardecer';

  @override
  String get theme_mint_forest => 'Bosque de Menta';

  @override
  String get theme_midnight => 'Modo Medianoche';

  @override
  String get change_atmosphere => 'Cambiar ambiente';

  @override
  String get custom_color => 'Color personalizado';

  @override
  String get custom_color_desc => 'Crea tu propio color de ambiente';

  @override
  String get cancel => 'Cancelar';

  @override
  String get confirm => 'Confirmar';

  @override
  String get confirm_delete_title => 'Confirmar eliminación';

  @override
  String get confirm_delete_memory_msg =>
      '¿Estás segura de que quieres que olvide esto? Esta acción no se puede deshacer.';

  @override
  String get delete_btn => 'Eliminar';

  @override
  String get memory_erased_msg => 'Esta memoria ha sido borrada.';

  @override
  String get delete_failed_msg => 'Error al eliminar';

  @override
  String get edit_memory_title => 'Editar recuerdo';

  @override
  String get modify_memory_hint => 'Modificar esta memoria...';

  @override
  String get memory_re_recorded_msg => 'Memoria registrada de nuevo';

  @override
  String get update_failed_msg => 'Error al actualizar';

  @override
  String get update_favorite_failed_msg =>
      'Error al actualizar el estado de favoritos';

  @override
  String char_notebook_title(String charName) {
    return 'Cuaderno de $charName';
  }

  @override
  String get error_loading_memory => 'Error al cargar la memoria';

  @override
  String get empty_notebook_msg =>
      'El cuaderno está vacío...\n¡Ve a chatear para que pueda escribir todo sobre ti!';

  @override
  String get date_format_text => 'd MMM yyyy';

  @override
  String get remove_special_focus => 'Quitar enfoque especial';

  @override
  String get mark_special_focus => 'Marcar como enfoque especial';

  @override
  String get edit_btn => 'Editar';

  @override
  String get load_gallery_failed => 'Error al cargar la galería';

  @override
  String get traditional_chinese => 'Chino tradicional';

  @override
  String get all => 'Todo';

  @override
  String get official_recommendation => 'Recomendación oficial';

  @override
  String get my_exclusive => 'Mi exclusivo';

  @override
  String encounter_count(int count) {
    return '$count encuentros';
  }

  @override
  String get official => 'Oficial';

  @override
  String get private => 'Privado';

  @override
  String get first_encounter => 'Primer encuentro';

  @override
  String char_exclusive_memory(String charName) {
    return 'Recuerdo exclusivo de $charName';
  }

  @override
  String affection_required_to_unlock(int affectionLevel) {
    return '¡El afecto debe llegar a $affectionLevel para desbloquear este recuerdo!';
  }

  @override
  String get affection => 'Afecto';

  @override
  String get unlock => 'Desbloquear';

  @override
  String get change_chat_bg => 'Cambiar fondo del chat';

  @override
  String confirm_change_chat_bg(String cgDesc, String charName) {
    return '¿Establecer \"$cgDesc\" como fondo del chat con $charName?';
  }

  @override
  String bg_changed_to(String cgDesc) {
    return 'Fondo cambiado a \"$cgDesc\"';
  }

  @override
  String get confirm_change => 'Confirmar cambio';

  @override
  String get empty_treasure_box =>
      'La caja del tesoro está vacía...\n¡Ve a chatear para encontrar huevos de pascua ocultos!';

  @override
  String get unknown_story => 'Historia desconocida';

  @override
  String get open_this_memory => 'Abrir este recuerdo';

  @override
  String get open_exclusive_story => 'Abrir historia exclusiva';

  @override
  String confirm_use_egg(String eggTitle) {
    return '¿Experimentar \"$eggTitle\" ahora?\n\n(Este artículo es de un solo uso e ingresará automáticamente a la historia después de usarlo)';
  }

  @override
  String get wait_a_bit => 'Espera un poco';

  @override
  String guiding_into_story(String eggTitle) {
    return 'Guiando a la historia...';
  }

  @override
  String get use_now => 'Usar ahora';

  @override
  String playback_failed_status(String statusCode) {
    return 'Error de reproducción, código: $statusCode';
  }

  @override
  String get playback_error => 'Ocurrió un error de reproducción';

  @override
  String get unknown_contact => 'Contacto desconocido';

  @override
  String call_memory_with(String charName) {
    return 'Recuerdo de llamada con $charName';
  }

  @override
  String unlock_affection_requirement(int affection) {
    return 'Se desbloquea con afecto $affection';
  }

  @override
  String get no_call_record =>
      'Parece que no hay registro de conversación para esta llamada...';

  @override
  String get me => 'Yo';

  @override
  String get playing => 'Reproduciendo...';

  @override
  String get listen => 'Escuchar';

  @override
  String get no_exclusive_voice =>
      '¡Este personaje aún no tiene una voz exclusiva!';

  @override
  String get voice_download_success =>
      'Datos de voz descargados con éxito, preparándose para reproducir...';

  @override
  String get onboarding_invitation => '— Invitación del Tiempo —';

  @override
  String get onboarding_welcome => 'Bienvenida a Lian Lian Shi Guang';

  @override
  String get onboarding_quote =>
      '\"Todo encuentro es un reencuentro después de una larga separación.\"';

  @override
  String get onboarding_gift_title => 'Regalo de primer encuentro: 50 Flores';

  @override
  String get onboarding_gift_subtitle =>
      'Estas flores te acompañarán al iniciar tu historia con él.';

  @override
  String get onboarding_start_button => 'Comienza tu viaje en el tiempo';

  @override
  String get onboarding_more_info => 'Descubre más sobre la historia';

  @override
  String get legal_agreement_prefix => 'Al continuar, aceptas nuestros';

  @override
  String get legal_terms_button => 'Términos de servicio';

  @override
  String get legal_and => ' y la ';

  @override
  String get legal_privacy_button => 'Política de privacidad';

  @override
  String get call_memory_title => 'Recuerdos de Llamadas';

  @override
  String get please_login_first => 'Por favor, inicia sesión primero';

  @override
  String get no_call_memories =>
      'Aún no hay recuerdos de llamadas guardados.\nSe pueden guardar un máximo de 10 registros.';

  @override
  String call_with_name(String name) {
    return 'Llamada con $name';
  }

  @override
  String call_duration(String time) {
    return 'Duración: $time';
  }

  @override
  String get delete_call_title => 'Eliminar Registro';

  @override
  String delete_call_confirm(String name) {
    return '¿Estás segura de que quieres eliminar este recuerdo con $name?\n(No se puede deshacer)';
  }

  @override
  String get keep_it => 'Mantener';

  @override
  String get confirm_delete => 'Eliminar';

  @override
  String get press_mic_to_speak =>
      'Presiona el micrófono para empezar a hablar...';

  @override
  String get call_ended => 'Llamada finalizada';

  @override
  String character_thinking(String name) {
    return '($name está pensando...)';
  }

  @override
  String character_picking_up(String name) {
    return '($name está contestando...)';
  }

  @override
  String get call_interrupted_login =>
      '(Llamada interrumpida) Por favor, inicia sesión primero...';

  @override
  String get silence => '(Silencio)';

  @override
  String get bad_signal => '(Mala señal...)';

  @override
  String get static_noise => '(Estática)... no se oye bien...';

  @override
  String get type_message_hint => 'Escribe un mensaje...';

  @override
  String get draft_saved_success =>
      '¡Borrador guardado con éxito en el Estudio Secreto!';

  @override
  String get draft_save_failed =>
      'Error al guardar, inténtalo de nuevo más tarde';

  @override
  String get draft_save_title => '¿Quieres guardar el borrador?';

  @override
  String get draft_save_content =>
      'Tu trabajo aún no se ha publicado, ¿quieres guardarlo en el Estudio Secreto primero?';

  @override
  String get not_save => 'No guardar';

  @override
  String get save_draft => 'Guardar borrador';

  @override
  String confirm_delete_char_content(String name) {
    return '¿Estás seguro de que quieres eliminar al personaje \"$name\"?\n\n¡Esta acción no se puede deshacer!';
  }

  @override
  String get char_deleted => 'Personaje eliminado';

  @override
  String get ok_button => '¡Vale!';

  @override
  String get cannot_save_title => 'No se puede guardar';

  @override
  String get cannot_save_content =>
      '¡Por favor, escribe el nombre del personaje y sube al menos un avatar!';

  @override
  String get word_count_exceeded => 'Demasiadas palabras';

  @override
  String word_count_error_detail(String field, int limit) {
    return 'El campo \"$field\" supera el límite de $limit palabras, por favor redúcelo antes de guardar.';
  }

  @override
  String get content_missing => 'Falta contenido';

  @override
  String get content_missing_personality =>
      '¡Por favor, completa la \"Personalidad detallada\"! Escribe al menos 10 palabras.';

  @override
  String get content_missing_bg =>
      '¡La \"Introducción del personaje\" es demasiado corta! Escribe al menos 20 palabras para explicar el contexto.';

  @override
  String get content_missing_tone =>
      '¡Configura el \"Tono y hábitos\" para evitar que el personaje se comporte de forma inconsistente (OOC)!';

  @override
  String get user_not_found => 'Error: Usuario no encontrado';

  @override
  String char_saved_success(String name, String action) {
    return '¡El personaje \"$name\" ha sido $action!';
  }

  @override
  String save_error_detail(String error) {
    return 'Error al guardar: $error';
  }

  @override
  String get easter_egg_add_title => 'Añadir huevo de pascua oculto';

  @override
  String get easter_egg_edit_title => 'Editar huevo de pascua';

  @override
  String get keyword_label => 'Palabra clave de activación (obligatorio)';

  @override
  String get keyword_hint =>
      'Ej.: ir al parque de atracciones, pastel de fresa';

  @override
  String get egg_title_label => 'Título del huevo de pascua (para jugadores)';

  @override
  String get egg_title_hint => 'Ej.: Cita de fin de semana';

  @override
  String get egg_teaser_label => 'Breve adelanto (para jugadores)';

  @override
  String get egg_teaser_hint => 'Describe cómo comienza la escena...';

  @override
  String get egg_scene_label => 'Cambio de escena forzado (opcional)';

  @override
  String get egg_scene_hint => 'Ej.: Parque de atracciones, Casa del terror';

  @override
  String get egg_prompt_label => 'Instrucción de guion';

  @override
  String get egg_prompt_hint =>
      'Cómo actuar en esta trama.\n(Sistema: La escena cambia al parque de atracciones, el personaje mira a (Nombre del jugador) y sonríe...)';

  @override
  String get confirm_button => 'Confirmar';

  @override
  String get keyword_empty_error => 'La palabra clave no puede estar vacía';

  @override
  String get voice_custom_title => 'Personalizar voz exclusiva';

  @override
  String get voice_custom_hint => 'Ej.: CEO autoritario, perrito tierno...';

  @override
  String get voice_generate_start => 'Empezar a generar';

  @override
  String get voice_bind_first =>
      '¡Por favor, selecciona y \"vincula\" una voz exclusiva primero!';

  @override
  String get voice_test_failed =>
      'Error en la prueba: ¡Haz clic en \"¡Te elijo a ti!\" para vincular la voz formalmente antes de ajustarla!';

  @override
  String voice_name_default(String name) {
    return 'Voz exclusiva de $name';
  }

  @override
  String get voice_description_default =>
      'Esta es una voz única creada para un personaje exclusivo en \"Lian Lian Shi Guang\", seleccionada y generada por el jugador.';

  @override
  String get voice_bind_failed =>
      'Error al vincular la voz, comprueba la cuota de la API o el estado de la red';

  @override
  String voice_bind_success(String name) {
    return '¡La voz del alma de \"$name\" ha sido vinculada formalmente!';
  }

  @override
  String get voice_bind_success_draft =>
      '¡Voz vinculada con éxito! ¡Ahora puedes mover la barra para probar las emociones!';

  @override
  String sync_failed(String error) {
    return 'Error de sincronización, comprueba la red: $error';
  }

  @override
  String edit_character_title(String name) {
    return 'Editar $name';
  }

  @override
  String get test_mode_tooltip => 'Prueba de funciones completa';

  @override
  String get test_mode_notice =>
      'El modo de prueba consumirá puntos según el precio original de cada modo y no contará para los recuerdos formales.';

  @override
  String get delete_character_tooltip => 'Eliminar personaje';

  @override
  String get tab_basic_story => 'Básico y trama';

  @override
  String get tab_voice => 'Voz exclusiva';

  @override
  String get tab_relationship => 'Relaciones sociales';

  @override
  String get save_changes_button => 'Guardar cambios';

  @override
  String get section_basic_info => 'Información básica';

  @override
  String get hint_occupation =>
      'Soporta múltiples identidades, usa barras o comas (ej.: Estudiante/Hacker)';

  @override
  String get hint_appearance =>
      'Ej.: Pelo largo plateado, ojos ambarinos, siempre lleva bata blanca...';

  @override
  String get section_story_identity => 'Trama y tu identidad';

  @override
  String get story_identity_desc =>
      'Define el inicio de la historia y tu configuración especial en este archivo';

  @override
  String get advanced_writing_tips_title => 'Consejos de escritura avanzada:\n';

  @override
  String get advanced_writing_tips_1 => 'En la historia o diálogos escribe ';

  @override
  String get advanced_writing_tips_2 => '(Nombre del jugador)';

  @override
  String get advanced_writing_tips_3 =>
      ', ¡el sistema lo reemplazará automáticamente por tu apodo real al jugar!\n';

  @override
  String get advanced_writing_tips_4 => 'Ejemplo: \"';

  @override
  String get advanced_writing_tips_5 => '(Nombre del jugador)';

  @override
  String get advanced_writing_tips_6 => ', ¿por qué llegas tan tarde?\"';

  @override
  String get background_label => 'Trasfondo y mundo del personaje';

  @override
  String get background_hint =>
      'Describe su pasado y el mundo (ej.: ciudad moderna, ABO, apocalipsis). Ej.: Es un mundo infestado de zombis y él es un soldado de élite que te protege...';

  @override
  String get story_summary_label => 'Resumen de la historia en una frase';

  @override
  String get story_initial_label => 'Historia del encuentro inicial';

  @override
  String get story_initial_hint =>
      'Ej.: Abres la puerta y lo ves sentado junto a la ventana. Se gira y dice: \"(Nombre del jugador), ven aquí.\"';

  @override
  String get first_line_label => 'Primera frase del personaje';

  @override
  String get first_line_hint =>
      'Ej.: (Nombre del jugador), por fin has llegado.';

  @override
  String get section_personality_evo => 'Evolución de personalidad y afecto';

  @override
  String get detailed_personality_label => 'Personalidad detallada';

  @override
  String get detailed_personality_hint =>
      'Describe su personalidad central. Ej.: Tsundere, duro por fuera y tierno por dentro. Frío con extraños, solo sonríe para el jugador.';

  @override
  String get affection_evo_desc =>
      'La IA determinará cuándo aumenta el afecto según esta configuración:';

  @override
  String get stage_1_label => 'Etapa 1: Desconocido/Alerta (Lv1)';

  @override
  String get stage_1_hint =>
      'Reacción al conocerse. Condiciones de afecto (ej.: cortesía, no husmear en su privacidad).';

  @override
  String get stage_2_label => 'Etapa 2: Conocido/Amigo (Lv2)';

  @override
  String get stage_2_hint =>
      'Cambios tras conocerse mejor. Condiciones de afecto (ej.: compartir dulces, hablar de gatos).';

  @override
  String get stage_3_label => 'Etapa 3: Íntimo/Amante (Lv3)';

  @override
  String get stage_3_hint =>
      'Reacción tras enamorarse por completo. ¿Tendrá celos? ¿Se enfadará en silencio?';

  @override
  String get social_interaction_label => 'Interacción social y ambiental';

  @override
  String get social_interaction_hint =>
      'Ej.: ¿Cómo trata a los extraños? ¿Cómo reacciona ante lo que detesta?';

  @override
  String get section_habits => 'Gustos y hábitos';

  @override
  String get tone_hint_detail =>
      'Obligatorio. Ej.: Habla poco, le gusta preguntar. Su coletilla es \"tonto\". No usar lenguaje de traducción automática.';

  @override
  String get dialogue_example_hint =>
      'Jugador: Estoy muy cansado.\nPersonaje: (Acaricia la cabeza) Sé bueno, ve a descansar pronto.';

  @override
  String get section_easter_eggs => 'Huevos de pascua y tramas especiales';

  @override
  String get no_easter_eggs =>
      'No hay huevos de pascua configurados, haz clic abajo para añadir uno';

  @override
  String get no_scene_change => 'Sin cambio de escena';

  @override
  String get add_easter_egg_button => 'Añadir huevo de pascua oculto';

  @override
  String get other_extra_info => 'Otra información complementaria';

  @override
  String get visibility_label => 'Visibilidad del personaje';

  @override
  String get visibility_public => 'Público';

  @override
  String get visibility_private => 'Privado';

  @override
  String get section_voice_gen => 'Generación de voz exclusiva';

  @override
  String get voice_gen_desc =>
      '¡Escribe palabras clave para que tenga una voz única en el mundo!\n(Recordatorio: si no te gusta el resultado, ¡puedes personalizarla de nuevo cuando quieras!)';

  @override
  String get voice_generating_status => 'Ajustando la voz...';

  @override
  String get voice_select_prompt =>
      'He preparado tres tipos de voz, elige una:';

  @override
  String voice_sample_name(int index) {
    return 'Muestra de voz $index';
  }

  @override
  String get voice_sample_desc =>
      'Haz clic en la tarjeta para elegir, haz clic a la derecha para probar';

  @override
  String get voice_preparing => 'La voz aún se está preparando...';

  @override
  String get voice_retry => 'Descartar y reintentar';

  @override
  String get voice_confirm_selection => '¡Te elijo a ti!';

  @override
  String get voice_bind_success_banner => '¡Voz exclusiva vinculada con éxito!';

  @override
  String get voice_remake => 'Rehacer voz';

  @override
  String get voice_btn_generating => 'Generando, espera por favor...';

  @override
  String get voice_btn_generate => 'Escribe palabras clave para generar voz';

  @override
  String get voice_advanced_tuning => 'Avanzado: Ajustar emociones al hablar';

  @override
  String get voice_stability_low => 'Salvaje/Susurro ';

  @override
  String voice_stability_value(String value) {
    return 'Racionalidad: $value';
  }

  @override
  String get voice_stability_high => 'Estable/Calma';

  @override
  String get voice_style_low => 'Distante/Reprimido';

  @override
  String voice_style_value(String value) {
    return 'Expresión dramática: $value';
  }

  @override
  String get voice_style_high => 'Exagerado/Apasionado';

  @override
  String get voice_test_btn_testing => 'Aplicando emoción...';

  @override
  String get voice_test_btn => 'Probar emoción actual';

  @override
  String get section_social_circle => 'Su círculo social';

  @override
  String get social_circle_desc =>
      'Configura su opinión sobre otros personajes. Cuando el jugador mencione a alguien en el chat, reaccionará según esto (ej.: celos, enfado).';

  @override
  String get social_no_drama =>
      'De momento no hay conflictos con otros galanes...';

  @override
  String social_target(String name) {
    return 'Objetivo: $name';
  }

  @override
  String social_attitude(String attitude) {
    return 'Opinión: $attitude';
  }

  @override
  String social_edit_title(String name) {
    return 'Editar opinión sobre $name';
  }

  @override
  String get social_attitude_label => 'Su opinión / Actitud';

  @override
  String get social_attitude_hint =>
      'Ej.: Cree que es un pesado, pero en el fondo confía en él...';

  @override
  String get social_save_changes => 'Guardar cambios';

  @override
  String get social_add_title => 'Añadir relación entre personajes';

  @override
  String get social_select_target => 'Elegir objetivo';

  @override
  String get social_thoughts_label => 'Lo que piensa de esta persona...';

  @override
  String get social_thoughts_hint =>
      'Ej.: Ese pianista hace demasiado ruido...';

  @override
  String get social_add_confirm => 'Confirmar';

  @override
  String get gallery_load_failed =>
      'Error al cargar imágenes \nComprueba la red.';

  @override
  String gallery_affection_req(int level) {
    return 'Afecto $level';
  }

  @override
  String get gallery_upload_limit => 'Máximo 10 imágenes';

  @override
  String get gallery_photo_setup => 'Condiciones para desbloquear foto';

  @override
  String get gallery_photo_desc_label => '¿Qué es esta foto?';

  @override
  String get gallery_photo_desc_hint => 'Ej.: Foto en pijama, foto de cita';

  @override
  String get gallery_photo_req_label => '¿Cuánto afecto requiere?';

  @override
  String get gallery_photo_req_hint => 'Escribe un número, 0 es gratis';

  @override
  String get gallery_cancel_upload => 'Cancelar';

  @override
  String get gallery_confirm_add => 'Confirmar';

  @override
  String get default_photo_desc => 'Foto exclusiva';

  @override
  String get draft_photo_desc => 'Foto borrador';

  @override
  String get loading_text => 'Cargando...';

  @override
  String get default_unnamed_character => 'Personaje sin nombre';

  @override
  String elevenlabs_error(String code) {
    return 'Error de ElevenLabs: $code';
  }

  @override
  String get voice_sample_script =>
      '(Se aclara la garganta) Hola. Esta es una prueba de voz exclusiva para mí. En los días venideros, estaré aquí contigo. Ya sea que estés feliz o triste, puedes compartirlo conmigo. ¿Te resulta cómodo este ritmo y tono? Si te gusta, fijemos esta voz como mi voz exclusiva para chatear contigo. Espero con ansias cada uno de nuestros días futuros.';

  @override
  String get voice_test_script =>
      '¿Acaso sabes en qué estoy pensando cada vez que te miro? ... De verdad que no sé qué hacer contigo.';

  @override
  String get field_background => 'Trasfondo del personaje';

  @override
  String get field_tone => 'Tono y hábitos';

  @override
  String get field_initial_story => 'Historia inicial';

  @override
  String get update_action => 'Actualizar';

  @override
  String get default_new_player => 'Nuevo jugador';

  @override
  String get translating_status => 'Traduciendo...';

  @override
  String get translate_profile_btn => 'Traducir contenido del perfil';

  @override
  String translate_failed(String error) {
    return 'Error en la traducción: $error';
  }

  @override
  String get like_own_char_warning =>
      '¡No puedes darle me gusta a un personaje que tú mismo creaste!';

  @override
  String get like_success_msg =>
      '¡Me gusta enviado! El creador se alegrará mucho';

  @override
  String get unlike_success_msg => 'Me gusta retirado';

  @override
  String get like_label => 'Me gusta';

  @override
  String get dislike_label => 'No me gusta';

  @override
  String get block_char => 'Bloquear este personaje';

  @override
  String get char_blocked_msg => 'Este personaje ha sido bloqueado.';

  @override
  String get dislike_dialog_title => '¿No te gusta este personaje?';

  @override
  String get dislike_dialog_subtitle =>
      'Cuéntanos el motivo en privado; lo revisaremos:';

  @override
  String get dislike_hint => 'Configuración aburrida, imágenes inapropiadas...';

  @override
  String get dislike_thanks =>
      '¡Gracias por tus comentarios! Hemos recibido tu mensaje privado.';

  @override
  String get dislike_submit => 'Enviar en secreto';

  @override
  String get report_title => ' Reportar comentario';

  @override
  String get report_subtitle =>
      'Elige el motivo del reporte:\nRevisaremos el contenido lo antes posible.';

  @override
  String get report_opt_1 => 'Contenido pornográfico o de violencia gráfica';

  @override
  String get report_opt_2 => 'Difamación, insultos o ataques al personaje';

  @override
  String get report_opt_3 => 'Discurso de odio o ataques personales';

  @override
  String get report_opt_4 => 'Spam o fraude publicitario';

  @override
  String get report_opt_5 => 'Otro contenido inapropiado';

  @override
  String get report_confirm => 'Confirmar reporte';

  @override
  String get report_success =>
      '¡Reportado con éxito, notificación recibida! Revisaremos el contenido pronto';

  @override
  String get report_failed =>
      'Error al reportar, por favor comprueba tu conexión.';

  @override
  String get lore_delete_title => 'Advertencia: Borrar memoria';

  @override
  String get lore_delete_content =>
      'Una vez borrada, esta memoria desaparecerá por completo. ¿Estás seguro de borrarla?';

  @override
  String get lore_delete_cancel => 'Me equivoqué';

  @override
  String get lore_delete_confirm => 'Confirmar borrado';

  @override
  String get lore_delete_success =>
      'Fragmento de memoria borrado por completo.';

  @override
  String get lore_add_title => 'Escribir nueva memoria';

  @override
  String get lore_edit_title => 'Editar fragmento de memoria ';

  @override
  String get lore_title_label => 'Título de la memoria';

  @override
  String get lore_title_hint => 'Ej.: El día lluvioso del primer encuentro';

  @override
  String get lore_teaser_label => 'Resumen / Introducción';

  @override
  String get lore_teaser_hint =>
      'Breve descripción que aparece en la tarjeta...';

  @override
  String get lore_content_label => 'Contenido completo de la memoria';

  @override
  String get lore_content_hint =>
      'Escribe aquí la historia detallada o configuración...';

  @override
  String get lore_lock_label => 'Sellar esta memoria';

  @override
  String get lore_lock_desc =>
      'Si se marca, solo el creador podrá verla; los jugadores no tendrán acceso';

  @override
  String get lore_empty_error =>
      '¡El título y el contenido no pueden estar vacíos!';

  @override
  String get lore_add_success => ' ¡Nueva memoria sellada con éxito!';

  @override
  String get lore_publish => 'Publicar memoria';

  @override
  String get lore_save_edit => 'Guardar cambios';

  @override
  String lore_write_first(Object pronoun) {
    return '¡Escribe el primer recuerdo de $pronoun!';
  }

  @override
  String lore_waiting(Object pronoun) {
    return 'Esperando la historia con $pronoun...';
  }

  @override
  String get lore_sealed_msg =>
      'Esta memoria está sellada y no está disponible actualmente.';

  @override
  String get lore_not_open_msg =>
      'Esta memoria aún no está abierta al público...';

  @override
  String get lore_unnamed => 'Fragmento sin nombre';

  @override
  String get lore_add_btn_limit =>
      'Escribir nuevo fragmento de memoria (límite de 10)';

  @override
  String get lore_collapse => 'Cerrar carta';

  @override
  String get echo_delete_title => 'Eliminar comentario';

  @override
  String get echo_delete_content =>
      '¿Seguro que quieres borrar este Eco Temporal?\n¡No se podrá recuperar!';

  @override
  String get echo_keep => 'Mantener';

  @override
  String get echo_clear_success => 'Eco temporal eliminado';

  @override
  String get echo_energy_full_title => 'Energía cósmica al límite';

  @override
  String get echo_energy_full_content =>
      'Tu energía temporal ha llegado al límite (máx. 3). ¡Borra experiencias antiguas para abrir nuevos registros cósmicos!';

  @override
  String get echo_write_title => 'Deja tu Eco Temporal ';

  @override
  String get echo_write_subtitle =>
      '¡Escribe tu experiencia o frases memorables aquí!';

  @override
  String get echo_hint =>
      '「Incluso si es el fin del mundo, priorizaré tu respiración...」';

  @override
  String get echo_theme_label => 'Elige el borde de la nota:';

  @override
  String get theme_butterfly => 'Mariposa';

  @override
  String get theme_sprout => 'Brote';

  @override
  String get theme_star => 'Cielo estrellado';

  @override
  String get theme_planet => 'Planeta';

  @override
  String get echo_publish_btn => 'Publicar registro temporal';

  @override
  String get echo_wall_title => 'Muro de Ecos Temporales';

  @override
  String get echo_leave_memory => 'Dejar experiencia';

  @override
  String get echo_empty_msg =>
      'Ningún viajero temporal ha dejado su registro aún...\n¿Quieres ser el primero?';

  @override
  String get creator_label => 'Creador';

  @override
  String get follow_btn => 'Seguir';

  @override
  String get followed_btn => 'Siguiendo';

  @override
  String get follow_own_warning =>
      '¡Los creadores no pueden seguirse a sí mismos! ';

  @override
  String follow_success_msg(String playerName, String creatorName) {
    return '¡$playerName ha seguido a $creatorName!';
  }

  @override
  String get mailbox_follow_title => 'Nuevo guardián obtenido';

  @override
  String mailbox_follow_body(String playerName) {
    return '¡$playerName acaba de seguirte!';
  }

  @override
  String get tab_private_profile => 'Perfil privado';

  @override
  String get tab_memory_fragments => 'Fragmentos de memoria';

  @override
  String get tab_time_echoes => 'Ecos temporales';

  @override
  String get chat_free_btn => 'Chat (Gratis)';

  @override
  String get start_story_btn => 'Empezar historia';

  @override
  String get default_chat_initial => '¿Necesitas algo de mí?';

  @override
  String get gallery_title => 'Fondo de llamada exclusivo';

  @override
  String gallery_current_affection(String value) {
    return 'Nivel de afecto actual: $value';
  }

  @override
  String get gallery_empty => 'Aún no hay fotos en la galería';

  @override
  String gallery_unlocked_msg(String desc) {
    return '¡Fondo establecido en «$desc»!';
  }

  @override
  String gallery_lock_msg(String value) {
    return '¡Alcanza el nivel de afecto $value para desbloquear!';
  }

  @override
  String get gallery_reset_bg => 'Fondo de llamada predeterminado restaurado';

  @override
  String get background_story_title => 'Historia del primer encuentro';

  @override
  String get background_story_empty =>
      'Este personaje es muy misterioso y aún no tiene una historia del primer encuentro...';

  @override
  String followed_creator_msg(String creatorName) {
    return 'Has seguido a $creatorName';
  }

  @override
  String get mailbox_title => 'Buzón exclusivo';

  @override
  String get mailbox_empty =>
      'El buzón está vacío. ¡Ve a publicar algo para atraerlo!';

  @override
  String get new_notification => 'Nueva notificación';

  @override
  String get default_he => 'Él';

  @override
  String affection_upgrade_title(String charName) {
    return '¡El afecto de $charName por ti ha aumentado!';
  }

  @override
  String get flower_reward => 'Has obtenido 5 puntos de flores';

  @override
  String get affection_quote_lv5 =>
      '«No esperaba... que te volvieras tan importante para mí. Tan importante que... no puedo imaginar un mundo sin ti».';

  @override
  String get affection_quote_lv4 =>
      '«Lo más afortunado de mi vida fue, probablemente, ese día en que miré atrás y te vi».';

  @override
  String get affection_quote_lv3 =>
      '«Últimamente... me he dado cuenta de que me quedo distraído más a menudo, y mi cabeza está llena de ti».';

  @override
  String get affection_quote_lv2 =>
      '«Ya que es tu invitación, supongo que podría sacar algo de tiempo, no es imposible».';

  @override
  String get affection_quote_lv1 =>
      '«Te he visto mucho últimamente, y siento que... no me molesta que nos veamos tan seguido».';

  @override
  String get affection_quote_lv0 =>
      '«Así que tú también estás aquí. ¿Es esto algún tipo de destino curioso?».';

  @override
  String get lore_edit_success =>
      '¡Fragmento de memoria actualizado con éxito!';

  @override
  String get delete_failed_network =>
      'Error al eliminar, por favor comprueba la red o los permisos.';

  @override
  String get ai_chat_language => 'Español';

  @override
  String get ai_chat_language_code => 'es-ES';

  @override
  String get chat_home_title => 'Mensajes';

  @override
  String get call_memory_tooltip => 'Recuerdos de llamadas';

  @override
  String get login_to_view_chat =>
      'Inicia sesión para ver el historial de chat';

  @override
  String load_chat_failed(String error) {
    return 'Error al cargar la lista de chats: $error';
  }

  @override
  String get chat_list_empty => 'La sala de chat está vacía...';

  @override
  String get go_to_encounter =>
      '¡Ve a \"Encuentro\" y busca a alguien con quien hablar!';

  @override
  String confirm_delete_chat(String charName) {
    return '¿Estás seguro de que quieres borrar la conversación con $charName?';
  }

  @override
  String affection_score_short(String score) {
    return 'Afecto $score';
  }

  @override
  String get character_not_found =>
      'No se pudo cargar la información del personaje; puede que haya sido eliminado.';

  @override
  String get preparing_chat_room => 'Preparando tu sala de chat exclusiva...';

  @override
  String get rename_chat_title => 'Nombra este recuerdo';

  @override
  String get rename_chat_hint =>
      'Ej.: Cambiar (Cheng Yu) por (Cuenta atrás del divorcio)';

  @override
  String get save_tag_btn => 'Guardar etiqueta';

  @override
  String get room_name_updated => '¡Nombre de la sala actualizado!';

  @override
  String update_failed(String error) {
    return 'Error en la actualización: $error';
  }

  @override
  String get chat_mode_daily => 'Diario';

  @override
  String get chat_mode_story => 'Historia';

  @override
  String get chat_mode_immersive => 'Inmersivo';

  @override
  String get chat_mode_gemini => 'Charla';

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
      'No se encontraron los datos del personaje. Regresa e inténtalo de nuevo o comprueba tu conexión.';

  @override
  String get chat_jump_success => 'Saltó a este recuerdo';

  @override
  String get chat_create_room_failed =>
      'La conexión parece inestable. Error al crear la sala de chat, inténtalo de nuevo.';

  @override
  String get chat_secret_file_title => 'Archivo confidencial';

  @override
  String get chat_secret_file_desc =>
      'El archivo del alma de este personaje ha sido archivado o configurado como privado. La información detallada no está disponible temporalmente.';

  @override
  String get chat_understood => 'Entendido';

  @override
  String chat_egg_unlocked(String title) {
    return 'Nuevo recuerdo obtenido: $title';
  }

  @override
  String get chat_egg_saved =>
      'Se ha añadido automáticamente a tu mochila exclusiva';

  @override
  String get chat_points_not_enough_title => 'Flores insuficientes';

  @override
  String get chat_points_not_enough_desc =>
      '¡No tienes suficientes Flores! Por favor, ve a la tienda para recargar.';

  @override
  String chat_call_confirm_title(String name) {
    return '¿Llamar a $name?';
  }

  @override
  String get chat_call_rule_1 => 'Cada llamada consume 20 Flores';

  @override
  String get chat_call_rule_2 =>
      'La llamada dura 1 minuto. Si no puedes hablar, puedes comunicarte por texto';

  @override
  String get chat_call_rule_3 =>
      'Se recomienda usar auriculares para escuchar su voz con claridad';

  @override
  String get chat_call_btn_cancel => 'Ahora no';

  @override
  String get chat_call_pref_title => 'Configura tus preferencias de llamada';

  @override
  String get chat_call_lang_select => 'Seleccionar idioma de llamada';

  @override
  String get chat_call_save_memory => 'Guardar recuerdo de esta llamada';

  @override
  String get chat_call_save_memory_desc =>
      'Podrás volver a escucharla cuando termine la llamada';

  @override
  String get chat_call_btn_start => 'Iniciar llamada';

  @override
  String chat_points_shortage(String points) {
    return '¡No hay suficientes puntos de Flores! Tienes $points puntos';
  }

  @override
  String get chat_room_not_ready =>
      'La sala de chat no está lista, vuelve a entrar.';

  @override
  String get chat_stop_generating_msg =>
      'Respuesta detenida, no se descontaron puntos';

  @override
  String get chat_heartbeat_up => 'Su corazón se acelera...';

  @override
  String get chat_heartbeat_down => 'Su mirada se volvió fría...';

  @override
  String get chat_msg_copy => 'Copiar contenido';

  @override
  String get chat_msg_copied => '¡Copiado al portapapeles!';

  @override
  String get chat_msg_report => 'Reportar este mensaje';

  @override
  String get chat_msg_suggest => 'Sugerir';

  @override
  String get chat_report_title => 'Reportar esta conversación';

  @override
  String get chat_report_lang => 'Apareció un idioma extranjero';

  @override
  String get chat_report_inapp => 'Respuesta inapropiada';

  @override
  String get chat_report_context => 'El contexto no está conectado';

  @override
  String get chat_report_other => 'Otras razones';

  @override
  String get chat_report_hint => 'Describe el problema que has encontrado...';

  @override
  String get chat_report_submit => 'Enviar';

  @override
  String get chat_report_success =>
      'Reporte enviado, lo ajustaremos lo antes posible';

  @override
  String get chat_suggest_title => 'Dar sugerencias';

  @override
  String get chat_suggest_hint => 'Escribe tus valiosas sugerencias...';

  @override
  String get chat_suggest_success =>
      'Gracias por tu sugerencia, la procesaremos lo antes posible';

  @override
  String get chat_del_warn =>
      'Los mensajes no se pueden recuperar una vez eliminados.';

  @override
  String get chat_reset_title => 'Restablecer memoria';

  @override
  String get chat_reset_desc =>
      'Elige el grado de restablecimiento:\n\n1. [Solo chat]: Borra el historial de chat pero mantiene el nivel de afecto.\n2. [Restablecimiento completo]: Todo vuelve a cero, como en el primer encuentro.';

  @override
  String get chat_reset_only_chat => 'Solo historial de chat';

  @override
  String get chat_reset_full => 'Restablecimiento completo';

  @override
  String get chat_reset_full_msg =>
      'Todo ha vuelto al principio, él ya no te recuerda...';

  @override
  String get chat_reset_chat_msg =>
      'Historial de chat borrado, pero su amor por ti permanece.';

  @override
  String get chat_edit_ai_hint => 'Editar su respuesta...';

  @override
  String get chat_edit_user_hint => 'Introduce el nuevo contenido...';

  @override
  String chat_no_voice_msg(String name) {
    return 'Todavía no hay voz para $name...';
  }

  @override
  String get chat_poke_btn => 'Tocar';

  @override
  String get chat_poke_success =>
      '¡Le dimos un toque al creador por ti! Espera con ansias a que su voz esté disponible~';

  @override
  String chat_gift_points_needed(String cost) {
    return '¡No hay suficientes puntos de Flores! Necesitas $cost puntos';
  }

  @override
  String get chat_levelup_soulmate => 'Alma gemela destinada';

  @override
  String get chat_levelup_normal => '¡Subida de nivel de relación!';

  @override
  String get chat_levelup_btn_soulmate => 'Grabar en el alma';

  @override
  String get chat_levelup_btn_normal => 'Aceptar con emoción';

  @override
  String get chat_loc_title => 'Enviar ubicación virtual';

  @override
  String get chat_loc_custom_btn => 'Enviar ubicación personalizada';

  @override
  String get chat_loc_hint => 'Introduce otro lugar... (Ej.: En tu corazón)';

  @override
  String get chat_loc_1 => 'Debajo de tu casa';

  @override
  String get chat_loc_2 => 'En la escuela';

  @override
  String get chat_loc_3 => 'En la cafetería por la que acabamos de pasar';

  @override
  String get chat_loc_4 => 'En la tienda de conveniencia';

  @override
  String get chat_interact_title => '¿Qué quieres hacer con él?';

  @override
  String get chat_interact_action => 'Toques y pequeños gestos';

  @override
  String get chat_interact_gift =>
      'Enviarle un pequeño regalo (consume Flores )';

  @override
  String get chat_action_poke => 'Tocar mejillas';

  @override
  String get chat_action_hug => 'Pedir un abrazo';

  @override
  String get chat_action_hand => 'Tomarse de la mano en secreto';

  @override
  String get chat_dice_btn => 'Lanzar dados';

  @override
  String get chat_loading_failed =>
      'Error al cargar la memoria, regresa e inténtalo de nuevo.';

  @override
  String get chat_test_mode_msg =>
      'El modo de prueba está activado, ¡chatea libremente! (Las conversaciones no se guardarán)';

  @override
  String get chat_empty_msg => '¡Comienza un viaje emocionante con él!';

  @override
  String get chat_ai_typing => 'Él está respondiendo...';

  @override
  String get chat_input_hint_default => 'Qué quieres decirle...';

  @override
  String get chat_typing_indicator => 'Escribiendo...';

  @override
  String get chat_menu_search => 'Buscar chat';

  @override
  String get chat_menu_gallery => 'Recuerdos y fondos exclusivos';

  @override
  String get chat_menu_aboutme => 'Relacionado conmigo';

  @override
  String get chat_menu_memo => 'Nota para él';

  @override
  String get chat_menu_period => 'Seguimiento del periodo';

  @override
  String get chat_menu_reset => 'Restablecer memoria';

  @override
  String get chat_search_hint => '¿Qué dulce conversación quieres revivir?';

  @override
  String get chat_search_empty => 'No se puede encontrar este recuerdo';

  @override
  String get chat_search_you => 'Tú dijiste';

  @override
  String get chat_search_him => 'Él dijo';

  @override
  String get chat_tool_backpack => 'Mochila';

  @override
  String get chat_tool_story => 'Resumen de la historia';

  @override
  String get chat_tool_photo => 'Fotos';

  @override
  String get chat_tool_record => 'Grabación de voz';

  @override
  String get chat_tool_profile => 'Archivos ShiGuang';

  @override
  String get chat_tool_interact => 'Interacciones';

  @override
  String get chat_record_recording => 'Grabando...';

  @override
  String get chat_record_start => 'Toca el micrófono para grabar';

  @override
  String get chat_record_done => 'Grabación terminada';

  @override
  String get chat_mode_daily_desc =>
      'Chat diario ligero y agradable, ¡como amigos!';

  @override
  String get chat_mode_story_desc => 'Progresión de la trama tipo novela.';

  @override
  String get chat_mode_immersive_desc =>
      'Experiencia sensorial definitiva, interacción profunda sin límites.';

  @override
  String get chat_switch_mode_title => 'Cambiar modo de chat';

  @override
  String get chat_voice_call => 'Llamada de voz';

  @override
  String chat_sys_gift(String playerName, String giftName) {
    return '[Evento del sistema] $playerName envió un [$giftName].';
  }

  @override
  String get rel_title_soulmate => 'Alma gemela/Amor profundo';

  @override
  String get rel_title_lover => 'Amor apasionado/Novio exclusivo';

  @override
  String get rel_title_ambiguous => 'Fase ambigua/Tanteando el terreno';

  @override
  String get rel_title_friend => 'Amigo normal/Cariño incipiente';

  @override
  String get rel_title_acquaintance => 'Conocido/Un poco familiar';

  @override
  String get rel_title_stranger => 'Desconocido/Primer encuentro';

  @override
  String get rel_title_tense => 'Relación tensa/Cansancio';

  @override
  String get rel_title_avoiding => 'Como extraños/Evitación deliberada';

  @override
  String get rel_title_hostile => 'Disgusto extremo/Hostilidad fría';

  @override
  String get rel_title_nemesis => 'Enemigos mortales/Nunca volver a verse';

  @override
  String get rel_msg_soulmate =>
      '«No esperaba... que te volvieras tan importante para mí. Tan importante que... no puedo imaginar un mundo sin ti».';

  @override
  String get rel_msg_lover =>
      '«Lo más afortunado de mi vida fue, probablemente, ese día en que miré atrás y te vi».';

  @override
  String get rel_msg_ambiguous =>
      '«Últimamente... me he dado cuenta de que me quedo distraído más a menudo, y mi cabeza está llena de ti».';

  @override
  String get rel_msg_friend =>
      '«Ya que es tu invitación, supongo que podría sacar algo de tiempo, no es imposible».';

  @override
  String get rel_msg_acquaintance =>
      '«Te he visto mucho últimamente, y siento que... no me molesta que nos veamos tan seguido».';

  @override
  String get rel_msg_stranger =>
      '«Así que tú también estás aquí. ¿Es esto algún tipo de destino curioso?».';

  @override
  String chat_edit_char_count(String count) {
    return '$count caracteres';
  }

  @override
  String get chat_mysterious_player => 'Jugador misterioso';

  @override
  String chat_poke_message(String playerName, String characterName) {
    return '¡El jugador $playerName está deseando escuchar la voz de $characterName, ve a generarla!';
  }

  @override
  String get gift_heart => 'Corazón';

  @override
  String get gift_flower => 'Flor';

  @override
  String get gift_sun => 'Sol';

  @override
  String get gift_confetti => 'Confeti';

  @override
  String get gift_coffee => 'Café';

  @override
  String get gift_cake => 'Pastel';

  @override
  String get chat_action_poke_prompt =>
      '(El jugador extiende la mano de repente y te toca la mejilla con picardía)';

  @override
  String get chat_action_hug_prompt =>
      '(El jugador abre los brazos con tristeza, pidiendo un abrazo cálido)';

  @override
  String get chat_action_hand_prompt =>
      '(El jugador te toma la mano en secreto debajo de la mesa)';

  @override
  String get chat_menu_send_location => 'Enviar ubicación virtual';

  @override
  String get weekday_mon => '(Lun)';

  @override
  String get weekday_tue => '(Mar)';

  @override
  String get weekday_wed => '(Mié)';

  @override
  String get weekday_thu => '(Jue)';

  @override
  String get weekday_fri => '(Vie)';

  @override
  String get weekday_sat => '(Sáb)';

  @override
  String get weekday_sun => '(Dom)';

  @override
  String chat_egg_unlocked_dynamic(String memoryName) {
    return 'Nuevo recuerdo obtenido: $memoryName';
  }

  @override
  String get chat_egg_saved_his_backpack =>
      'Se ha añadido automáticamente a su mochila exclusiva';

  @override
  String get chat_profile_updated_msg =>
      '¡Archivo ShiGuang actualizado! Él recordará tus últimos ajustes';

  @override
  String get comment_loading_author => 'Cargando...';

  @override
  String comment_post_failed(String error) {
    return 'Error al comentar, comprueba la conexión: $error';
  }

  @override
  String get comment_delete_confirm_desc =>
      '¿Estás seguro de que quieres eliminar permanentemente este comentario?';

  @override
  String get comment_delete_failed =>
      'Error al eliminar, comprueba tu conexión de red';

  @override
  String get comment_identity_title => 'Seleccionar identidad';

  @override
  String get comment_identity_myself => 'Yo mismo';

  @override
  String get comment_report_title => 'Confirmar denuncia';

  @override
  String get comment_report_rules_title => ' Normas de denuncia de comentarios';

  @override
  String get comment_report_rules_desc =>
      '1ª infracción: Advertencia del sistema y un registro de infracción.\n2⃣ 2ª infracción: Prohibición de comentar por 1 día.\n3⃣ Reincidencia: Función de denuncia desactivada por 14 días y visibilidad reducida.\n\nPara casos graves de malicia:\nProhibición de interactuar con personajes por 1 día e ID publicado en el tablón por 3 días (prohibido cambiar el ID durante este tiempo).\n\nUna vez enviada la denuncia, el resultado final se te notificará por [Correo del juego].\nPor favor, respeta a los demás y denuncia con sensatez.';

  @override
  String get comment_report_understood => 'Lo he entendido';

  @override
  String get comment_report_confirm_desc =>
      '¿Estás seguro de que quieres denunciar este comentario?\nLas denuncias malintencionadas pueden ser sancionadas.';

  @override
  String get comment_report_submit_btn => 'Confirmar denuncia';

  @override
  String get comment_report_success =>
      '¡Gracias por tu denuncia, lo verificaremos pronto!';

  @override
  String get comment_report_failed =>
      'Error al enviar la denuncia, inténtalo de nuevo más tarde.';

  @override
  String get comment_option_delete => 'Eliminar comentario';

  @override
  String get comment_option_report => 'Denunciar comentario';

  @override
  String comment_time_days_ago(String days) {
    return 'Hace $days días';
  }

  @override
  String comment_time_hours_ago(String hours) {
    return 'Hace $hours horas';
  }

  @override
  String comment_time_mins_ago(String mins) {
    return 'Hace $mins minutos';
  }

  @override
  String get comment_time_just_now => 'Recién';

  @override
  String get comment_sheet_title => 'Comentarios';

  @override
  String get comment_empty_state => 'Aún no hay comentarios, ¡sé el primero!';

  @override
  String get comment_reply_btn => 'Responder';

  @override
  String comment_replying_to(String name) {
    return 'Respondiendo a @$name';
  }

  @override
  String comment_input_hint(String name) {
    return 'Comentar como $name...';
  }

  @override
  String char_story_expect(String pronoun) {
    return 'Esperando la historia con $pronoun...';
  }

  @override
  String get common_update_failed => 'Error al actualizar, comprueba la red';

  @override
  String get char_edit_fragment => 'Editar fragmento';

  @override
  String char_dislikes(String dislikes) {
    return 'No le gusta: $dislikes';
  }

  @override
  String char_likes(String likes) {
    return 'Le gusta: $likes';
  }

  @override
  String char_age_occupation(String age, String job) {
    return '$age años | $job';
  }

  @override
  String get common_got_it => 'Entendido';

  @override
  String get common_add_failed => 'Error al añadir, comprueba la red';

  @override
  String common_delete_failed_with_err(String error) {
    return 'Error al eliminar, comprueba el estado de la red: $error';
  }

  @override
  String get char_exclusive_guardian => 'Guardián exclusivo';

  @override
  String mailbox_like_body(String playerName, String charName) {
    return '¡A $playerName le ha gustado $charName!';
  }

  @override
  String chat_translation_prefix(String content) {
    return '[Trad] $content (Este es el contenido emocional traducido)';
  }

  @override
  String get player_default_nickname => 'Viajero';

  @override
  String get moment_create_title => 'Crear nueva publicación';

  @override
  String get moment_create_post_btn => 'Publicar';

  @override
  String get moment_create_hint => 'Comparte algo nuevo...';

  @override
  String get moment_create_error_empty =>
      '¡Se requiere al menos texto o una imagen!';

  @override
  String get moment_create_error_failed =>
      'Error al publicar, inténtalo de nuevo más tarde';

  @override
  String get moment_create_visibility_public => 'Público (Visible para todos)';

  @override
  String get moment_create_visibility_private =>
      'Privado (Solo visible para amigos)';

  @override
  String chat_player_sent_location(String location) {
    return '(El jugador envió una ubicación: $location)';
  }

  @override
  String get chat_you => 'Tú';

  @override
  String get chat_opponent => 'Oponente';

  @override
  String chat_dice_duel_result(String name) {
    return '[Evento del sistema] ¡Duelo de dados con $name! El resultado es...';
  }

  @override
  String get chat_loading_status => 'Cargando...';

  @override
  String chat_error_load_msg(String error) {
    return 'Error al cargar el mensaje: $error';
  }

  @override
  String get chat_voice_msg_label => 'Mensaje de voz';

  @override
  String chat_special_story_trigger(String title) {
    return '[Historia especial desbloqueada: $title]';
  }

  @override
  String common_edit_failed(String error) {
    return 'Error al editar: $error';
  }

  @override
  String common_reset_failed(String error) {
    return 'Error al restablecer: $error';
  }

  @override
  String get chat_default_greeting => 'Hola...';

  @override
  String get chat_memory_cleared => 'Memoria borrada por completo';

  @override
  String get chat_history_reset => 'Conversación restablecida';

  @override
  String chat_profile_full(String name, String identity, String birthday,
      String height, String appearance, String job, String intro) {
    return '[ Archivo ShiGuang Exclusivo - $name ]\n━━━━━━━━━━━━━━━━━━\nNombre: $identity\nCumpleaños: $birthday\nAltura: $height\nApariencia: $appearance\nOcupación: $job\n\n[ Sobre los fragmentos de su alma ]\n$intro\n━━━━━━━━━━━━━━━━━━';
  }

  @override
  String chat_profile_locked(String nickname, String birthday) {
    return '[ Archivo ShiGuang Exclusivo ]\n━━━━━━━━━━━━━━━━━━\nNombre: $nickname\nCumpleaños: $birthday\n\nOtros datos del personaje aún no están desbloqueados...\n(¡Rellena el perfil completo para que te conozca mejor en el universo paralelo! )\n━━━━━━━━━━━━━━━━━━';
  }

  @override
  String get profile_unnamed_file => 'Archivo sin nombre';

  @override
  String get chat_default_player_name => 'Jugador';

  @override
  String get error_system_confusion =>
      'El sistema está un poco confundido, inténtalo de nuevo.';

  @override
  String get error_msg_send_failed =>
      'Error al enviar el mensaje, inténtalo de nuevo.';

  @override
  String get error_system_busy =>
      'Sistema ocupado, inténtalo de nuevo más tarde.';

  @override
  String get error_network_unavailable =>
      'No se puede conectar en este momento, inténtalo de nuevo.';

  @override
  String chat_call_ended(String name, String time) {
    return 'Llamada terminada, hablaste con $name durante $time';
  }

  @override
  String chat_exclusive_story(String title) {
    return 'Historia exclusiva: $title';
  }

  @override
  String chat_teaser_exclusive(String name) {
    return 'Este es un recuerdo oculto exclusivo para ti y $name...';
  }

  @override
  String chat_teaser_keyword(String keyword) {
    return 'Un recuerdo exclusivo sobre «$keyword» se ha desbloqueado en silencio...';
  }

  @override
  String chat_hidden_event_trigger(String title, String scene) {
    return '[Evento oculto activado: $title]\n$scene';
  }

  @override
  String get chat_first_line_fallback =>
      '......(Te mira en silencio, como si esperara a que hablaras primero)';

  @override
  String get chat_new_room_created => 'Nueva sala de chat creada';

  @override
  String portfolio_title(String nickname) {
    return 'Portafolio de $nickname';
  }

  @override
  String get enter_secret_studio => 'Entrar a mi estudio secreto';

  @override
  String get no_public_character_mine =>
      '¡Aún no has publicado ningún personaje público!\nVe al estudio a crear uno';

  @override
  String get no_public_character_other =>
      'Este creador aún no ha publicado ningún personaje...';

  @override
  String get delete_draft_title => 'Eliminar borrador';

  @override
  String get confirm_delete_draft_msg =>
      '¿Estás seguro de que quieres eliminar este personaje sin terminar?\n(No se puede deshacer una vez eliminado)';

  @override
  String get draft_cleared_success => 'Borrador eliminado con éxito';

  @override
  String get login_required_for_studio =>
      '¡Inicia sesión primero para entrar al estudio!';

  @override
  String get my_secret_studio_title => 'Mi estudio secreto';

  @override
  String get create_new_character_btn => 'Crear nuevo personaje';

  @override
  String get unnamed_draft => 'Borrador sin nombre';

  @override
  String get click_to_edit_story =>
      'Haz clic para seguir editando su historia...';

  @override
  String get label_draft => 'Borrador';

  @override
  String get studio_empty_title => 'El estudio está vacío por ahora';

  @override
  String get studio_empty_subtitle =>
      '¡Haz clic en la esquina inferior para empezar a crear tu primer personaje!';

  @override
  String get common_no_changes => 'No hay cambios';

  @override
  String get moment_updated_success => '¡Publicación actualizada!';

  @override
  String common_save_failed(String error) {
    return 'Error al guardar: $error';
  }

  @override
  String get moment_edit_title => 'Editar publicación';

  @override
  String get action_change_image => 'Cambiar imagen';

  @override
  String get action_remove_image => 'Eliminar imagen';

  @override
  String get moment_delete_confirm_title =>
      '¿Estás segura de que quieres eliminar esta publicación?';

  @override
  String get moment_delete_confirm_content =>
      '¡Después de eliminarla, este recuerdo de tus Momentos desaparecerá!';

  @override
  String get action_confirm_delete => 'Confirmar eliminación';

  @override
  String get friend_unknown => 'Un amigo';

  @override
  String moment_like_yours(String nickname) {
    return '¡A $nickname le encanta tu publicación!';
  }

  @override
  String moment_like_others(String nickname, String authorName) {
    return '$nickname piensa que $authorName es encantador y le dio un me gusta.';
  }

  @override
  String get moment_like_success => '¡Tu latido ha sido enviado!';

  @override
  String get moment_notification_new_like => '¡Nuevo me gusta!';

  @override
  String moment_mention_mail_body(String nickname, String name) {
    return '¡$nickname mencionó a @$name en una publicación!';
  }

  @override
  String get moment_detail_title => 'Detalles de la publicación';

  @override
  String get moment_not_found =>
      'Parece que esta publicación ha desaparecido...';

  @override
  String get moment_comment_title => 'Comentarios de Momentos';

  @override
  String get moment_comment_empty => 'Nadie ha comentado aún, ¡sé la primera!';

  @override
  String moment_replying_to(String name) {
    return 'Respondiendo a @$name';
  }

  @override
  String moment_reply_hint(String name) {
    return 'Responder a @$name...';
  }

  @override
  String get moment_leave_comment_hint => 'Deja tu respuesta...';

  @override
  String get moment_delete_permanent_confirm =>
      'Esta publicación se eliminará permanentemente. ¿Estás seguro?';

  @override
  String get moment_action_delete => 'Eliminar publicación';

  @override
  String get moment_action_report => 'Denunciar esta publicación';

  @override
  String get moment_action_share => 'Compartir esta publicación';

  @override
  String get moment_forward_hint =>
      'Reenviar esta publicación a un personaje...';

  @override
  String moment_reply_private(String name) {
    return 'Responder por mensaje privado a $name';
  }

  @override
  String moment_go_to_chat_msg(String name) {
    return '¡Vamos a chatear con $name con esta publicación!';
  }

  @override
  String get moment_share_to_apps => 'Compartir en otras aplicaciones';

  @override
  String moment_likes_label(String count) {
    return '$count Hojas';
  }

  @override
  String moment_external_share_content(
      String appName, String author, String content, String appLink) {
    return '【$appName】Ven a ver la publicación de $author: $content\n\nDescárgala ahora y comienza tus momentos exclusivos: $appLink';
  }

  @override
  String get moment_forward_title =>
      'Reenviar al personaje con el que estás chateando';

  @override
  String get moment_forward_empty_state =>
      '¡Aún no tienes chats activos!\nVe al vestíbulo a buscar a alguien especial';

  @override
  String moment_forward_template(String author, String content) {
    return '【Reenviado una publicación】\nAutor: $author\nContenido: $content';
  }

  @override
  String moment_forward_success(String name) {
    return '¡Compartido discretamente con $name!';
  }

  @override
  String get action_send => 'Enviar';

  @override
  String get memo_delete_confirm =>
      '¿Estás seguro de que quieres eliminar esta nota? Esta acción no se puede deshacer.';

  @override
  String get memo_add_title => 'Añadir nota';

  @override
  String get memo_edit_title => 'Editar nota';

  @override
  String memo_hint_text(String name) {
    return '¿Qué te gustaría anotar sobre $name?';
  }

  @override
  String get memo_label_reminder_date => 'Fecha de recordatorio:';

  @override
  String get memo_action_save => 'Guardar nota';

  @override
  String get memo_error_empty_content => '¡El contenido no puede estar vacío!';

  @override
  String memo_list_title(String name) {
    return 'Notas con $name';
  }

  @override
  String get memo_empty_state =>
      '¡Aún no hay notas!\n¡Haz clic en la esquina superior derecha para añadir una!';

  @override
  String memo_reminder_date_display(String date) {
    return 'Fecha de aviso: $date';
  }

  @override
  String get daily_gift_title => 'Regalo diario del tiempo';

  @override
  String daily_login_welcome(String appName, String amount) {
    return '¡Bienvenido/a de nuevo a $appName!\nInicia sesión hoy para recibir $amount puntos de Lenguaje de las Flores.';
  }

  @override
  String get title_daily_check_in => 'Registro diario';

  @override
  String success_claim_reward(String amount) {
    return '¡Has recibido $amount puntos de Lenguaje de las Flores!';
  }

  @override
  String get error_claim_failed =>
      'Error al recibir, por favor comprueba la red e inténtalo de nuevo.';

  @override
  String get action_claim_now => 'Recibir ahora';

  @override
  String get common_or => 'o';

  @override
  String get title_language_settings => 'Ajustes de idioma';

  @override
  String get app_name => 'Lianlian Shiguang';

  @override
  String get login_slogan => 'Comienza tus momentos exclusivos';

  @override
  String get login_with_google => 'Iniciar sesión con Google';

  @override
  String get login_with_apple => 'Iniciar sesión con Apple';

  @override
  String get login_with_facebook => 'Iniciar sesión con Facebook';

  @override
  String get login_with_email => 'Iniciar sesión con cuenta Lianlian (Correo)';

  @override
  String get title_contact_us_heading => '¡Valoramos mucho tus sugerencias!';

  @override
  String get desc_contact_us_body =>
      'Por favor, escribe tus ideas aquí para ayudarnos a mejorar el juego.';

  @override
  String get error_feedback_empty =>
      '¡El contenido de la sugerencia no puede estar vacío!';

  @override
  String get email_subject_feedback =>
      'Lianlian Shiguang - Comentarios de los jugadores';

  @override
  String get msg_email_app_not_found_copied =>
      'No se puede abrir el correo automáticamente, ¡se ha copiado el correo oficial para ti!';

  @override
  String get title_contact_us => 'Contáctanos';

  @override
  String get desc_contact_us =>
      '¡Valoramos mucho tus sugerencias!\nPor favor, escribe tus ideas aquí para ayudarnos a mejorar el juego.';

  @override
  String get hint_enter_feedback =>
      'Por favor, introduce tu sugerencia aquí...';

  @override
  String get action_send_via_email => 'Enviar por correo electrónico';

  @override
  String get error_email_password_empty =>
      '¡El correo y la contraseña no pueden estar vacíos!';

  @override
  String get auth_error_default =>
      'Ocurrió un error, inténtalo de nuevo más tarde.';

  @override
  String get auth_error_user_not_found =>
      'No se encuentra este correo, ¡por favor regístrate primero!';

  @override
  String get auth_error_wrong_password =>
      '¡Contraseña incorrecta, inténtalo de nuevo!';

  @override
  String get auth_error_email_in_use =>
      '¡Este correo ya está registrado! Por favor, inicia sesión directamente.';

  @override
  String get auth_error_weak_password =>
      'La contraseña es muy débil, ¡ingresa al menos 6 caracteres!';

  @override
  String get auth_error_invalid_email => '¡Formato de correo inválido!';

  @override
  String get title_welcome_back => 'Bienvenido/a de nuevo';

  @override
  String get title_register_account => 'Registrar cuenta exclusiva';

  @override
  String get label_email => 'Correo electrónico';

  @override
  String get label_password => 'Contraseña';

  @override
  String get action_login => 'Iniciar sesión';

  @override
  String get action_register => 'Registrarse';

  @override
  String get prompt_no_account =>
      '¿Aún no tienes cuenta? Haz clic aquí para registrarte';

  @override
  String get prompt_has_account =>
      '¿Ya tienes cuenta? Haz clic aquí para iniciar sesión';

  @override
  String get error_nickname_empty => '¡El apodo no puede estar vacío!';

  @override
  String get profile_saved_success => '¡Perfil guardado!';

  @override
  String get error_id_empty => '¡El ID no puede estar vacío!';

  @override
  String get error_id_too_long =>
      '¡La longitud del ID no puede exceder los 10 caracteres!';

  @override
  String get error_id_already_used =>
      'Este ID ya está en uso, ¡por favor elige otro!';

  @override
  String profile_save_failed(String error) {
    return 'Error al guardar: $error';
  }

  @override
  String get draft_saved_success_msg =>
      '¡Entendido! Lo hemos guardado en borradores, ¡puedes volver a editarlo en cualquier momento!';

  @override
  String get dialog_reminder_title => 'Recordatorio';

  @override
  String get warning_id_not_edited =>
      'El ID exclusivo aún no ha sido editado, ¿seguro que quieres guardar ahora?';

  @override
  String get action_continue_editing => 'Continuar editando';

  @override
  String get action_edit_later => 'Editar más tarde';

  @override
  String get action_edit_later_short => 'Editar luego';

  @override
  String get action_cancel_changes => 'Cancelar cambios';

  @override
  String get error_birthdate_locked =>
      '¡La fecha de nacimiento ya está configurada y no se puede cambiar!';

  @override
  String get action_select_avatar => 'Seleccionar avatar';

  @override
  String get action_choose_from_gallery => 'Elegir de la galería';

  @override
  String get title_adjust_avatar => 'Ajustar tu avatar';

  @override
  String get avatar_updated_success => 'Avatar actualizado para ti';

  @override
  String get title_create_profile => 'Crear tu perfil';

  @override
  String get title_edit_profile => 'Editar perfil';

  @override
  String get label_your_nickname => 'Tu apodo';

  @override
  String get label_player_exclusive_id => 'ID exclusivo de jugador';

  @override
  String get msg_id_locked =>
      'El ID está bloqueado y no se puede volver a cambiar.';

  @override
  String get msg_id_change_chance =>
      'Tienes una oportunidad gratuita para cambiar tu ID.';

  @override
  String get action_select_birthdate =>
      'Por favor, selecciona tu fecha de nacimiento';

  @override
  String label_birthdate(String date) {
    return 'Fecha de nacimiento: $date';
  }

  @override
  String get msg_birthdate_immutable =>
      'El cumpleaños no se puede cambiar una vez configurado';

  @override
  String get action_start_journey => 'Comenzar el viaje';

  @override
  String get action_add_image => 'Añadir imagen';

  @override
  String moment_like_self(String nickname) {
    return '¡A $nickname le encanta tu publicación!';
  }

  @override
  String moment_like_other(String nickname, String authorName) {
    return '$nickname piensa que $authorName es encantador y le dio un me gusta.';
  }

  @override
  String get task_social_tour_complete =>
      '¡Misión de Tour Social completada! ¡No olvides reclamar tus flores!';

  @override
  String get wall_title_shiguang => 'Muro ShiGuang';

  @override
  String get wall_tab_explore => 'Explorar';

  @override
  String get wall_tab_exclusive => 'Exclusivo';

  @override
  String get more_options => 'Más opciones';

  @override
  String get delete_warning =>
      'Tras eliminarla, la publicación no se podrá recuperar';

  @override
  String get delete_success => 'Eliminado con éxito';

  @override
  String get notification_new_comment => '¡Nuevo comentario!';

  @override
  String notification_like_from_sender(String senderName) {
    return '¡A $senderName le ha gustado tu publicación!';
  }

  @override
  String get empty_public_moments_prompt =>
      'Actualmente está vacío,\n¡ve a publicar tu primera publicación pública!';

  @override
  String get empty_private_moments_prompt =>
      'Aún no hay momentos en el círculo,\n¡ve a crear recuerdos con él!';

  @override
  String get profile_archived_or_deleted_message =>
      'Este archivo del alma ha sido archivado por el creador, marcado como privado o se ha desvanecido en el torrente del tiempo...\n\nQuizás en un universo paralelo, tengáis la oportunidad de encontraros de nuevo.';

  @override
  String get leave_silently => 'Irse en silencio';

  @override
  String get character_post_schedule =>
      'Programación de publicaciones de personajes';

  @override
  String get creator_self => 'Creador (Tú)';

  @override
  String get post_identity_prompt => '¿Con qué identidad vas a publicar hoy?';

  @override
  String get identity_creator => 'Identidad de Creador';

  @override
  String get identity_character => 'Identidad de Personaje';

  @override
  String get decide_post_time_prompt =>
      '¡Ayúdales a decidir la hora de publicación!';

  @override
  String get auto_post_schedule_hint =>
      'Si se activa, las publicaciones se publicarán automáticamente a la hora especificada\n( Consejo: ¡Usa horas no exactas para que parezca más humano!)';

  @override
  String get no_characters_created_yet =>
      '¡Aún no has creado ningún personaje!';

  @override
  String time_hour(String hour) {
    return 'A las $hour';
  }

  @override
  String time_minute(String minute) {
    return '$minute min';
  }

  @override
  String get empty_public_moments_short => 'No hay publicaciones públicas aún';

  @override
  String get empty_private_moments_short => 'El círculo está muy tranquilo';

  @override
  String get my_created_characters => 'Mis personajes creados';

  @override
  String get no_characters_yet => 'Aún no se han creado personajes';

  @override
  String play_count_display(int count) {
    return 'Veces jugado: $count';
  }

  @override
  String care_calendar_title(String characterName) {
    return 'Calendario de cuidados de $characterName';
  }

  @override
  String get care_calendar_greeting => '¿Cómo te sientes hoy?';

  @override
  String get care_calendar_save_btn =>
      'Guarda el registro, deja que él te cuide';

  @override
  String get care_calendar_delete_confirm => '¿Quieres eliminar este registro?';

  @override
  String care_calendar_save_success(String characterName) {
    return '$characterName: \"Lo he anotado todo. Han sido días difíciles para ti, pero siempre estaré a tu lado.\"';
  }

  @override
  String get daily_gift_success => '¡Regalo diario reclamado con éxito!';

  @override
  String get check_in_fail_network =>
      'Fallo al registrar, comprueba tu conexión de red';

  @override
  String task_completed(String taskName) {
    return 'Misión completada: $taskName';
  }

  @override
  String task_reward_claimed(String taskName, String rewardAmount) {
    return '¡Reclamaste con éxito $rewardAmount flores de \"$taskName\"!';
  }

  @override
  String claim_failed_error(String e) {
    return 'Error al reclamar: $e';
  }

  @override
  String get tab_heartbeat_diary => 'Diario de latidos';

  @override
  String get tab_daily_chit_chat => 'Charla diaria';

  @override
  String get task_desc_chat_3_times =>
      'Chatea 3 veces con un personaje en el modo cotidiano';

  @override
  String get tab_story_progression => 'Progreso de la historia';

  @override
  String get task_desc_story_1_time =>
      'Completa 1 interacción en el modo historia';

  @override
  String get tab_social_tour => 'Tour social';

  @override
  String get task_like_three_moments =>
      'Dale me gusta a 3 Momentos para obtener Hojas';

  @override
  String get btn_claimed => 'Reclamado';

  @override
  String get btn_claim => 'Reclamar';

  @override
  String get btn_incomplete => 'Incompleto';

  @override
  String get network_unstable_retry =>
      'Conexión inestable, inténtalo de nuevo más tarde';

  @override
  String get title_time_travel => 'Viaje en el tiempo';

  @override
  String get select_chat_mode => 'Seleccionar modo de chat';

  @override
  String get mode_chat => 'Chat';

  @override
  String get mode_daily_desc => 'Charla informal para mantener el vínculo';

  @override
  String get mode_story_desc =>
      'Sumérgete en la historia para una experiencia inmersiva';

  @override
  String get greeting_hello => '¡Hola!';

  @override
  String get greeting_default_daily => '¿Me buscabas?';

  @override
  String get title_personal_homepage => 'Página personal';

  @override
  String get title_time_letters => 'Cartas del tiempo';

  @override
  String get status_signed_in_today => 'Registrado hoy';

  @override
  String get status_signing_in => 'Registrando...';

  @override
  String get status_daily_sign_in => 'Registro diario (+10 flores)';

  @override
  String get toast_id_copied => '¡ID copiado!';

  @override
  String get hint_click_avatar_to_edit =>
      'Haz clic en el avatar para editar el perfil';

  @override
  String get title_my_friends => 'Mis amigos';

  @override
  String get action_show_all => 'Mostrar todo';

  @override
  String get empty_no_characters_created =>
      'Aún no has creado ningún personaje.';

  @override
  String get common_close => 'Cerrar';

  @override
  String get search_companion_title => 'Buscar compañero ShiGuang';

  @override
  String get search_name_placeholder => 'Introduce su nombre...';

  @override
  String get search_no_match_hint =>
      '¿No se encuentra el personaje, pruebas con otro nombre?';

  @override
  String character_info_full(String age, String occupation) {
    return '$age años | $occupation';
  }

  @override
  String character_info_age_only(String age) {
    return '$age años';
  }

  @override
  String get empty_state_warmth =>
      'El calor residual del tiempo y el espacio aún permanece aquí...';

  @override
  String get error_login_required_add_friend =>
      '¡Por favor, inicia sesión primero para añadir amigos!';

  @override
  String get dialog_title_remove_friend => 'Confirmar eliminar amigo';

  @override
  String dialog_msg_remove_friend(String characterName) {
    return '¿Estás segura de que quieres eliminar a $characterName de tu lista de amigos?';
  }

  @override
  String get action_remove => 'Eliminar';

  @override
  String snackbar_friend_removed(String characterName) {
    return '$characterName eliminado/a de amigos';
  }

  @override
  String get action_remove_friend => 'Eliminar amigo';

  @override
  String get dialog_title_block => 'Confirmar bloqueo';

  @override
  String dialog_msg_block(String characterName) {
    return 'Una vez bloqueado/a, no volverás a ver ninguna información sobre $characterName. ¿Estás segura de bloquearlo/a?';
  }

  @override
  String snackbar_blocked(String characterName) {
    return 'Se ha bloqueado a $characterName';
  }

  @override
  String get action_block_character => 'Bloquear este personaje';

  @override
  String dialog_title_report(String characterName) {
    return 'Denunciar a $characterName';
  }

  @override
  String get input_hint_report_reason =>
      'Por favor, introduce el motivo de la denuncia...';

  @override
  String get action_submit => 'Enviar';

  @override
  String get snackbar_report_success =>
      'Gracias por tu informe, lo revisaremos lo antes posible.';

  @override
  String get snackbar_report_fail =>
      'Fallo al enviar, inténtalo de nuevo más tarde';

  @override
  String get action_report_character => 'Denunciar este personaje';

  @override
  String get title_meet_him => 'Conoce a tu chico ideal';

  @override
  String text_character_count(int count) {
    return 'Cantidad de personajes: $count';
  }

  @override
  String get msg_no_more_encounters_today =>
      '¡Eso es todo por los encuentros de hoy!';

  @override
  String get msg_check_new_encounters =>
      '¡Vuelve a mirar para ver si hay nuevos encuentros!';

  @override
  String get action_refresh => 'Actualizar';

  @override
  String get tab_friends => 'Amigos';

  @override
  String get msg_mysterious_profile =>
      'Esta persona es muy misteriosa y no ha dejado nada...';

  @override
  String text_age_and_identities(String age, String identities) {
    return '$age años | $identities';
  }

  @override
  String get snackbar_operation_failed =>
      'Operación fallida, inténtalo de nuevo más tarde';

  @override
  String get action_view_translation => 'Ver traducción';

  @override
  String get label_translation_result => 'Resultado de la traducción:';

  @override
  String get errorWebPageUnavailable =>
      'No se puede abrir la página web temporalmente, inténtalo de nuevo más tarde';

  @override
  String get resetAppearanceTitle => '¿Restablecer apariencia?';

  @override
  String get resetAppearanceWarning =>
      '¡Esto eliminará la imagen de fondo y los colores que has elegido cuidadosamente!';

  @override
  String get appearanceRestored => 'Apariencia predeterminada restaurada';

  @override
  String get confirmReset => 'Confirmar restablecimiento';

  @override
  String get resetToDefaultAppearance => 'Restaurar apariencia predeterminada';

  @override
  String get clearCustomSettings =>
      'Borrar todos los colores e imágenes de fondo personalizados';

  @override
  String get contactUs => 'Contáctanos';

  @override
  String get contactDescription =>
      'Cuéntanos cualquier idea que tengas o infórmanos de errores';

  @override
  String get vibrationHapticTitle => 'Vibración de latido';

  @override
  String get vibrationHapticDescription =>
      'Activa la vibración del teléfono cuando el nivel de afecto cambia significativamente';

  @override
  String get splash_loading_universe =>
      'Despertando el universo de \'Lianlian ShiGuang\'...';

  @override
  String get shop_title => 'Tienda de Flores';

  @override
  String get shop_current_points_label => 'Puntos de flores actuales';

  @override
  String get shop_tab_top_up => 'Recargar puntos';

  @override
  String get shop_tab_history => 'Historial de transacciones';

  @override
  String get shop_empty_history => '¡Aún no hay registros de flores!';

  @override
  String get shop_unknown_item => 'Artículo desconocido';

  @override
  String get shop_first_purchase_bonus => '1.ª compra +100%';

  @override
  String get story_summary_title => 'Nuestra historia';

  @override
  String get story_summary_empty_content =>
      'El contenido del resumen está vacío.';

  @override
  String get story_summary_deleted_toast => 'Recuerdo eliminado';

  @override
  String story_summary_empty_list(String name) {
    return 'Vuestra historia aún no ha comenzado...\n¡Chatea más y deja que $name\nescriba vuestro primer recuerdo!';
  }

  @override
  String get gallery_photo_edit_title => 'Editar ajustes de foto';

  @override
  String get gallery_photo_edit_desc => 'Nombre/Descripción de la foto';

  @override
  String get gallery_photo_edit_req =>
      'Desbloquear nivel de afecto (Ajustar a 0 para convertir en avatar)';

  @override
  String get reset_to_default => 'Restablecer';

  @override
  String get reset_bg_title => 'Restaurar fondo predeterminado';

  @override
  String get reset_bg_content =>
      '¿Estás segura de que quieres cancelar la foto exclusiva y volver al fondo de pantalla predeterminado?';

  @override
  String get reset_bg_success => 'Fondo predeterminado restaurado';

  @override
  String get confirm_reset => 'Confirmar';

  @override
  String selectedMessagesCount(int count) {
    return 'Seleccionados: $count';
  }

  @override
  String get screenshotShare => 'Compartir captura';

  @override
  String exclusiveMomentsWith(String name) {
    return 'Momentos exclusivos con $name';
  }

  @override
  String get downloadToUnlock =>
      'Descarga \'Lianlian ShiGuang\' para desbloquear el romance exclusivo';

  @override
  String get exclusiveMomentsGenerated => 'Momentos exclusivos generados';

  @override
  String get selectAgain => 'Elegir de nuevo';

  @override
  String get downloadAndShare => 'Descargar y compartir';

  @override
  String inviteToMeet(String name) {
    return '¡Ven a \'Lianlian ShiGuang\' y encuentra a tu $name!';
  }

  @override
  String get shop_log_monthly_card =>
      'Activado: Contrato Estelar (Puntos instantáneos de la tarjeta mensual)';

  @override
  String shop_log_top_up_double(int points) {
    return 'Recarga: $points puntos (incluye un bono del 100 % por la primera compra)';
  }

  @override
  String shop_log_top_up_normal(int points) {
    return 'Recarga: $points pts';
  }

  @override
  String get shop_purchase_success_title => '¡Compra realizada con éxito!';

  @override
  String shop_purchase_success_body(int points) {
    return 'Se han añadido $points puntos de flores.';
  }

  @override
  String get shop_purchase_success_double_bonus =>
      '¡Felicidades! ¡Has desbloqueado una bonificación del 100 % por tu primera compra!';

  @override
  String get shop_purchase_awesome => '¡Genial!';

  @override
  String get shop_purchase_failed_title => 'Compra cancelada o fallida';

  @override
  String shop_purchase_failed_body(String errorCode) {
    return 'No se ha realizado ningún cargo.\n\n(Código de error: $errorCode)';
  }

  @override
  String get shop_monthly_card_name => '【Lianlian ShiGuang: Contrato Estelar】';

  @override
  String shop_monthly_card_status_active(int days) {
    return 'Contrato activo: $days días restantes';
  }

  @override
  String get shop_monthly_card_status_inactive =>
      'Activa las bonificaciones de luz estelar de 30 días ahora';

  @override
  String get shop_monthly_card_limit_reached => 'Límite alcanzado';

  @override
  String get shop_monthly_card_promo_desc =>
      'Consigue 250 flores al instante, reclama 10 flores al día';

  @override
  String get task_monthly_title => 'Contrato Estelar: Privilegio diario';

  @override
  String get task_monthly_locked => 'Bloqueado';

  @override
  String get task_monthly_subtitle_active =>
      'Distribución de beneficios exclusivos de tarjeta mensual ';

  @override
  String get task_monthly_subtitle_inactive =>
      'Desbloquea la tarjeta mensual 【Contrato Estelar】 para activar esta misión ';

  @override
  String get task_monthly_log_name => 'Privilegio diario de tarjeta mensual';

  @override
  String get profile_id_locked => 'ID exclusivo bloqueado';

  @override
  String get profile_copy_id => 'Haz clic para copiar ID';

  @override
  String get referral_log_newbie_reward =>
      'Invitación Estelar: Recompensa de nuevo usuario';

  @override
  String get referral_log_inviter_reward =>
      'Invitación Estelar: Recompensa por meta de amigo';

  @override
  String get referral_success_title => '¡Invitación Estelar desbloqueada!';

  @override
  String get referral_success_content =>
      '¡Felicidades! ¡Has conversado profundamente con un personaje durante 15 líneas!\n\nLa \'Recompensa de nuevo usuario: 50 puntos\' ha sido entregada en tu cuenta, ¡y tu amigo también ha recibido una recompensa de 50 puntos de forma simultánea!';

  @override
  String get profile_referral_title => 'Invitación Estelar';

  @override
  String get profile_referral_hint =>
      'Introduce el código de invitación de tu amigo';

  @override
  String get profile_referral_bind_btn => 'Vincular';

  @override
  String profile_referral_pending(Object id) {
    return 'Has aceptado la invitación del jugador $id\n¡Chatea con un personaje durante 15 líneas para desbloquear 50 puntos de flores!';
  }

  @override
  String get profile_referral_err_self =>
      '¡No puedes introducir tu propio código de invitación!';

  @override
  String get profile_referral_err_duplicate =>
      '¡Ya has vinculado un código de invitación!';

  @override
  String get profile_referral_err_not_found =>
      'Jugador no encontrado. ¡Por favor, verifica el código de invitación!';

  @override
  String get profile_referral_success =>
      '¡Vinculado con éxito! ¡Ve a chatear con los personajes!';

  @override
  String get profile_referral_err_expired =>
      'Lo sentimos, ¡el código de invitación para nuevos usuarios debe vincularse dentro de los 3 días posteriores al registro!';

  @override
  String profile_share_message(String character, String code) {
    return '¡He comenzado un viaje emocionante con $character en \'Lianlian ShiGuang\'! Descarga la app ahora e introduce mi código de invitación estelar: 【$code】 en tu página de perfil. ¡Ambos ganaremos 50 flores gratis!\n\nEnlace de descarga:\nhttps://lianlianshiguang.web.app/download/';
  }

  @override
  String get chat_levelup_share_btn =>
      'Presume de este momento emocionante a tus amigos';

  @override
  String profile_my_invite_code_with_char(String character) {
    return 'Mi código de invitación exclusivo (Favorito actual: $character)';
  }

  @override
  String get profile_send_invite_btn => 'Enviar Invitación Estelar a amigos';

  @override
  String get profile_fallback_character => 'Personaje favorito';

  @override
  String get profile_copy_success =>
      '¡Código de invitación copiado al portapapeles!';

  @override
  String get profile_referral_rule_title => 'Reglas de Invitación Estelar';

  @override
  String get profile_referral_rule_receiver =>
      '¡Después de vincular el código, solo tienes que chatear con cualquier personaje favorito durante 15 líneas y tanto tú como tu invitador recibirán una recompensa de 50 flores al mismo tiempo!\n\nNota: Introduce el código de invitación dentro de los 3 días posteriores al registro de la cuenta para que sea válido.';

  @override
  String get profile_referral_rule_inviter =>
      '¡Invita a nuevos amigos a descargarse la app e introducir tu código de invitación! Cuando completen la vinculación dentro de los 3 días posteriores al registro y chateen con cualquier personaje durante 15 líneas, ¡ambos recibirán una recompensa de 50 flores simultáneamente!';

  @override
  String get error_user_not_found =>
      'Usuario no encontrado, por favor inicia sesión de nuevo';

  @override
  String get error_id_taken => '¡Este ID ya está en uso, por favor elige otro!';

  @override
  String get error_id_taken_short => '¡Este ID ya está en uso!';

  @override
  String get shop_restocking => 'La tienda se está reabasteciendo...';

  @override
  String get shop_preview_mode =>
      'Actualmente en modo de vista previa de la tienda';

  @override
  String get friendlyReminderTitle => 'Recordatorio amigable';

  @override
  String get editProfileHint =>
      '¡De acuerdo! Si deseas editar tu identidad, por favor haz clic en \'Perfil Shiguang\' dentro de la nube en la esquina inferior izquierda para completarlo.';

  @override
  String get starlightContractTitle => 'Contrato de Luz Estelar activado';

  @override
  String get dailyLimitReachedPrefix => '¡El límite de hoy se ha agotado!\n\n';

  @override
  String get monthlyPassExhausted =>
      'El límite de tu tarjeta mensual se ha agotado.';

  @override
  String get subscribeMonthlyPassPrompt =>
      'Contrata la 【Tarjeta Mensual Lianlian】 para disfrutar de 20 oportunidades de regeneración al día, haciendo que cada una de sus respuestas se acerque más a tu corazón.';

  @override
  String get goToSubscribeButton => 'Ir a activar';

  @override
  String get profileUpdatedSuccess => '¡Perfil Shiguang actualizado!';

  @override
  String get continueChatTitle => 'Continuar conversación';

  @override
  String continueChatCostWarning(int cost) {
    return 'Permitirle continuar consumirá $cost flores\n¿Estás segura de que deseas continuar?';
  }

  @override
  String get dontShowAgainToday => 'No volver a mostrar hoy';

  @override
  String get confirmContinue => 'Confirmar';

  @override
  String get hiddenPromptContinue => 'Por favor, continúa';

  @override
  String confirmDeleteMessagesTitle(int count) {
    return '¿Estás segura de que deseas eliminar estos $count mensajes?';
  }

  @override
  String regenerateButtonLabel(int current, int max) {
    return 'Regenerar ($current/$max)';
  }

  @override
  String get systemPreparingWait =>
      'El sistema aún se está preparando, por favor espera...';

  @override
  String get noMessagesToRegenerate =>
      '¡No hay mensajes que se puedan regenerar en este momento!';

  @override
  String get continueButton => 'Continuar';

  @override
  String get creatorExclusive => 'Exclusivo del creador';

  @override
  String ageAndOccupation(String age, String occupation) {
    return '$age años | $occupation';
  }

  @override
  String get likesLabel => 'Le gusta';

  @override
  String get dislikesLabel => 'No le gusta';

  @override
  String birthdayLabel(String birthday) {
    return 'Cumpleaños: $birthday';
  }

  @override
  String heightLabel(String height) {
    return 'Altura: $height cm';
  }

  @override
  String get backgroundStoryLabel => 'Historia de fondo';

  @override
  String get noneLabel => 'Ninguno';

  @override
  String flowerPointsCount(String points) {
    return '$points flores';
  }

  @override
  String get passGuideTitle => '¿Por qué necesitas la Tarjeta Mensual?';

  @override
  String get passGuideRegenerateTitle => '¿Por qué necesitas \'Regenerar\'?';

  @override
  String get passGuideRegenerateContent =>
      'A veces, la IA puede ser un poco despistada e insensible. Cuando te encuentres con una respuesta que no te convenza, ¡solo tienes que pulsar \'Regenerar\' y será como volver atrás en el tiempo! Podrás hacer que se lo piense mejor hasta que diga esa frase perfecta que hará que se te acelere el corazón.';

  @override
  String get passGuideAffectionTitle => '¿De qué sirve acelerar el afecto?';

  @override
  String get passGuideAffectionContent =>
      'En el juego, el afecto es la única llave para desbloquear los \'secretos más profundos\' y las \'fotos íntimas privadas\' de los personajes. El beneficio del 20% te permitirá adentrarte en lo más profundo de su corazón mucho más rápido que los demás.';

  @override
  String get passGuideUnlockButton => 'Cerrar';

  @override
  String get pleaseWait => 'Por favor, espera';

  @override
  String get createNewProfileTitle => 'Crear nuevo Perfil Shiguang';

  @override
  String get editProfileTitle => 'Editar Perfil Shiguang';

  @override
  String get profileEditDescription =>
      '¡Crea diferentes personalidades para que conozca a una tú diferente en universos paralelos!';

  @override
  String get profileNameLabel => 'Nombre del perfil (Solo visible para ti)';

  @override
  String get profileNameHint => 'Ej: Estudiante menor, CEO autoritaria';

  @override
  String get profileNicknameLabel => 'Nombre / Apodo';

  @override
  String get profileNicknameHint => 'Ej: Sakura, Presidenta Li';

  @override
  String get profileHeightLabel => 'Altura';

  @override
  String get profileHeightHint => 'Ej: 160cm';

  @override
  String get profileAppearanceLabel => 'Apariencia';

  @override
  String get profileAppearanceHint =>
      'Ej: Cabello largo y negro, le gusta usar vestidos';

  @override
  String get profileOccupationLabel => 'Profesión';

  @override
  String get profileOccupationHint => 'Ej: Pintora independiente';

  @override
  String get profileIntroLabel => 'Personalidad y presentación';

  @override
  String get profileIntroHint =>
      'Ej: Un poco despistada, le encantan los dulces...';

  @override
  String get profileNameEmptyWarning =>
      '¡Por favor, dale un nombre a este perfil!';

  @override
  String profileSaveError(String error) {
    return 'Error al guardar: $error';
  }

  @override
  String get saveProfileButton => 'Guardar perfil';

  @override
  String get fillLaterButton => 'Llenar más tarde';

  @override
  String get exclusiveProfileTitle => 'Perfil Shiguang exclusivo';

  @override
  String get profileSelectionDescription =>
      'Elige la identidad que deseas usar para interactuar con él (lista compartida por personaje, máx. 10)';

  @override
  String profileSwitchError(String error) {
    return 'Error al cambiar: $error';
  }

  @override
  String get unnamedProfile => 'Perfil sin nombre';

  @override
  String get noOccupationYet => 'Profesión no especificada';

  @override
  String get createNewProfileButton => 'Crear nuevo Perfil Shiguang';

  @override
  String snackbar_friend_added(String characterName) {
    return '$characterName ha sido añadido a tus amigos';
  }

  @override
  String reward_points_added(Object amount) {
    return '+$amount flores';
  }

  @override
  String get task_reward_already_claimed =>
      'Ya has reclamado la recompensa de esta misión hoy';

  @override
  String get do_not_show_again_today => 'No volver a mostrar hoy';

  @override
  String add_friend_success(String characterName) {
    return '¡$characterName ha sido añadido con éxito como amigo!';
  }

  @override
  String get chat_menu_aboutus => 'Sobre nosotros';

  @override
  String get about_us_empty_hint =>
      'Añade recuerdos importantes / tramas en la esquina superior derecha\npara seguir avanzando juntos de la mano';

  @override
  String get about_us_limit_error =>
      'Los recuerdos exclusivos han alcanzado el límite de 10. ¡Por favor, elimina los recuerdos antiguos primero!';

  @override
  String get about_us_add_title => 'Añadir recuerdo exclusivo';

  @override
  String get about_us_field_title => 'Título';

  @override
  String get about_us_hint_title => 'Ej: Primer encuentro';

  @override
  String get about_us_field_subtitle => 'Subtítulo';

  @override
  String get about_us_hint_subtitle => 'Ej: Principios del verano de 2025';

  @override
  String get about_us_field_content => 'Contenido';

  @override
  String get about_us_hint_content =>
      'Escribe vuestras tramas importantes o promesas...';

  @override
  String get about_us_add_button => 'Añadir';

  @override
  String get about_us_delete_tooltip => 'Eliminar este recuerdo';

  @override
  String get about_us_delete_title => 'Eliminar recuerdo';

  @override
  String get about_us_delete_confirm =>
      '¿Estás segura de que deseas eliminar este recuerdo? ¡No se podrá recuperar después de eliminarlo!';

  @override
  String get about_us_delete_success => 'Recuerdo eliminado';

  @override
  String get pack_first_meet => 'Paquete de Primer encuentro';

  @override
  String get pack_crush => 'Paquete de Romance ambiguo';

  @override
  String get pack_heartbeat => 'Paquete de Latido sutil';

  @override
  String get pack_passionate => 'Paquete de Amor apasionado';

  @override
  String get pack_soulmate => 'Paquete de Almas gemelas';

  @override
  String get pack_waiting => 'Paquete de Dulce espera';

  @override
  String get pack_trust => 'Paquete de Confianza plena';

  @override
  String get pack_iloveyou => 'Paquete de Te amo';

  @override
  String get pack_honeymoon => 'Paquete de Luna de miel';

  @override
  String get pack_promise => 'Paquete de Compromiso';

  @override
  String get pack_companion => 'Paquete de Compañía eterna';

  @override
  String get pack_deep_love => 'Paquete de Amor profundo';

  @override
  String get pack_long_lasting => 'Paquete de Amor duradero';

  @override
  String get pack_the_one => 'Paquete de Mi único amor';

  @override
  String get pack_beloved => 'Paquete de Amor adorado';

  @override
  String get pack_lifetime => 'Paquete de Toda una vida juntos';

  @override
  String get pack_vow => 'Paquete de Voto sagrado';

  @override
  String get pack_eternal => 'Paquete de Amantes eternos';

  @override
  String get pack_exclusive => 'Paquete exclusivo';

  @override
  String get monthly_privilege_reroll_title =>
      'Desbloquear \'Regenerar\' exclusivo';

  @override
  String get monthly_privilege_reroll_desc =>
      '¡Hasta 20 oportunidades de regeneración al día, hasta que diga la frase que más deseas escuchar!';

  @override
  String get monthly_privilege_affinity_title => 'Aumento rápido de afecto';

  @override
  String get monthly_privilege_affinity_desc =>
      '¡Consigue un 20% más de puntos de afecto en tus interacciones para desbloquear fotos privadas exclusivas y sorpresas mucho más rápido!';

  @override
  String get monthly_manual_button => '¿Por qué necesitas la Tarjeta Mensual?';

  @override
  String get nav_encounter => 'Encuentro';

  @override
  String get nav_moments => 'Momentos';

  @override
  String get birthday_dialog_title => 'Sorpresa de cumpleaños';

  @override
  String get birthday_dialog_content =>
      '¡Hoy es tu aniversario exclusivo!\n\nPor favor, acepta este regalo:\n¡Hoy todos los chats son T.O.T.A.L.M.E.N.T.E G.R.A.T.I.S!';

  @override
  String get birthday_dialog_button => 'Comenzar un día romántico';

  @override
  String get about_us_edit_title => 'Editar recuerdo';

  @override
  String get about_us_edit_confirm => 'Confirmar modificación';

  @override
  String get save => 'Guardar';

  @override
  String get openSourceLicenses => 'Licencias de código abierto';

  @override
  String get openSourceLicensesDescription =>
      'Ver las licencias de software de código abierto de terceros';

  @override
  String get call_login_title => 'Iniciar sesión requerido';

  @override
  String get call_login_content =>
      '¡Inicia sesión para desbloquear la función exclusiva de llamadas de voz!';

  @override
  String get cancel_later => 'Más tarde';

  @override
  String get go_to_login => 'Ir a iniciar sesión';

  @override
  String get easter_egg_title => 'Huevo de pascua oculto descubierto';

  @override
  String easter_egg_content(String title) {
    return 'Has activado \'$title\'.\n\n¿Quieres usar esta trama especial?';
  }

  @override
  String get easter_egg_cancel => 'No usar';

  @override
  String get easter_egg_confirm => 'Usar huevo de pascua';

  @override
  String get common_update_success => 'Modificado con éxito';

  @override
  String get common_update_failed_try_again =>
      'Error al modificar. Por favor, inténtalo de nuevo más tarde';

  @override
  String get no_voice_available => 'No hay audio disponible por ahora';

  @override
  String get gift_insufficient_title => 'Saldo insuficiente';

  @override
  String get gift_insufficient_prompt =>
      '¿Quieres ir a conseguir más Monedas Fanhua?';

  @override
  String get not_now => 'Ahora no';

  @override
  String get go_to_get => 'Ir a conseguir';

  @override
  String get status_published => 'Publicado';

  @override
  String get monthly_card_success_title =>
      '¡Tarjeta Mensual Premium desbloqueada con éxito!';

  @override
  String get monthly_card_success_subtitle =>
      '¡Gracias por tu suscripción! Tus privilegios exclusivos ya están activos:';

  @override
  String get monthly_card_perk_1 => 'Recibe al instante 250 Flores del Tiempo';

  @override
  String get monthly_card_perk_2 =>
      'Reclama 10 Flores del Tiempo adicionales al iniciar sesión diariamente';

  @override
  String get monthly_card_perk_3 =>
      'Desbloquea el límite exclusivo de interacciones de afecto';

  @override
  String get monthly_card_start_perks =>
      'Comenzar a disfrutar de los beneficios';

  @override
  String get tip_post_like =>
      'Después de dar me gusta, puedes verlo en\nContenido favorito';

  @override
  String get tip_post_bookmark =>
      'Después de guardar, puedes verlo en\n\"Mis marcadores\"';

  @override
  String get tip_time_echoes =>
      'Después de dejar tu experiencia\naparecerán comentarios flotantes al buscar';

  @override
  String get tip_call_memory =>
      '¡Los audios guardados después de las llamadas\nestarán aquí!';

  @override
  String get tip_chat_notifications =>
      'Aquí puedes\nver las nuevas notificaciones';

  @override
  String get tip_moments_wall_menu =>
      'Toca aquí para\nprogramar publicaciones del personaje';

  @override
  String get forgot_password => '¿Olvidaste tu contraseña?';

  @override
  String get forgot_password_empty_email =>
      'Por favor, introduce tu correo primero y luego haz clic en ¿Olvidaste tu contraseña?';

  @override
  String get forgot_password_email_sent =>
      'Se ha enviado el correo de restablecimiento de contraseña. Por favor, revisa tu bandeja de entrada';

  @override
  String get forgot_password_error_default =>
      'Error al enviar el correo de restablecimiento. Por favor, inténtalo de nuevo más tarde';

  @override
  String get forgot_password_error_invalid_email =>
      'El formato del correo electrónico no es correcto';

  @override
  String get forgot_password_error_user_not_found =>
      'No se encontró ninguna cuenta con este correo electrónico';

  @override
  String forgot_password_error_with_message(String error) {
    return 'Error al enviar el correo de restablecimiento: $error';
  }

  @override
  String get terms_not_accepted_toast =>
      'Por favor, lee y acepta los Términos de uso y las Normas de la comunidad primero';

  @override
  String get terms_content =>
      'Bienvenido a Lian Lian Shi Guang.\n\nAntes de utilizar este servicio, debes aceptar cumplir con estos Términos de uso y las Normas de la comunidad.\n\nNo debes subir, crear, publicar ni transmitir ningún contenido que sea ilegal, infractor, pornográfico, con desnudez, violento, odioso, acosador, abusivo, fraudulento, spam u otro tipo de contenido objetable, ofensivo o que perjudique los derechos de los demás.\n\nLian Lian Shi Guang aplica una política de tolerancia cero frente al contenido inapropiado y el comportamiento abusivo. Si un usuario viola las normas, podemos eliminar el contenido relevante, restringir funciones o suspender/cancelar la cuenta.\n\nLos usuarios pueden denunciar el contenido inapropiado o a los usuarios abusivos a través de las funciones integradas de denuncia y bloqueo de la aplicación.';

  @override
  String get community_rules_title => 'Normas de la comunidad';

  @override
  String get community_rules_content =>
      'Lian Lian Shi Guang busca proporcionar un entorno de interacción seguro, amigable y respetuoso para los creadores y usuarios.\n\nNo permitimos los siguientes contenidos o comportamientos:\n1. Desnudez, contenido pornográfico o insinuaciones sexuales inapropiadas\n2. Acoso, abuso, acoso escolar (bullying) o amenazas a otros\n3. Odio, discriminación o incitación a la violencia\n4. Contenido sangriento, violento o con conductas peligrosas\n5. Infracción de derechos de autor, derechos de imagen u otros derechos de terceros\n6. Mensajes no deseados (spam), estafas o conductas maliciosas\n7. Otro contenido objetable o no apto para mostrarse públicamente\n\nLos usuarios pueden denunciar el contenido inapropiado y bloquear a los usuarios abusivos. Una vez bloqueado, el contenido de dicho usuario dejará de mostrarse en tu pantalla.';

  @override
  String get block_self_error => 'No puedes bloquear tu propio contenido';

  @override
  String get block_user_title => '¿Bloquear a este usuario?';

  @override
  String get block_user_content =>
      'Una vez bloqueado, ya no verás el contenido publicado por este usuario.\nTambién recibiremos una notificación y realizaremos una revisión.';

  @override
  String get block_user_success =>
      'Se ha bloqueado a este usuario, el contenido relacionado se ha eliminado de tu Muro';

  @override
  String get block_user_failed =>
      'Error al bloquear. Por favor, inténtalo de nuevo más tarde';

  @override
  String get terms_checkbox_read_agree => 'He leído y acepto los';

  @override
  String get terms_checkbox_terms => '《Términos de uso》';

  @override
  String get terms_checkbox_and => 'y las';

  @override
  String get terms_checkbox_rules => '《Normas de la comunidad》';

  @override
  String get hidden_moments => 'Momentos ocultos';

  @override
  String get hide_moment_title => '¿Ocultar este Momento?';

  @override
  String get hide_moment_content =>
      'Una vez oculto, esta publicación ya no aparecerá en tu Muro.';

  @override
  String get hide => 'Ocultar';

  @override
  String get hide_moment_success => 'Se ha ocultado este Momento';

  @override
  String get hide_moment_failed =>
      'Error al ocultar. Por favor, inténtalo de nuevo más tarde';

  @override
  String get block_character_not_found =>
      'No se encontraron los datos del personaje. No se puede bloquear';

  @override
  String get block_character_title => '¿Bloquear a este personaje?';

  @override
  String block_character_content(String authorName) {
    return 'Una vez bloqueado, ya no verás los momentos publicados por \"$authorName\". Si este contenido infringe las normas, también recibirremos una notificación y realizaremos una revisión.';
  }

  @override
  String block_character_success(String authorName) {
    return 'Se ha bloqueado a \"$authorName\", los momentos relacionados se han ocultado';
  }

  @override
  String get block_character_failed =>
      'Error al bloquear. Por favor, inténtalo de nuevo más tarde';

  @override
  String get hidden_moments_title => 'Momentos ocultos';

  @override
  String get hidden_moments_empty => 'No hay momentos ocultos por el momento';

  @override
  String get hidden_moments_load_failed =>
      'Error al cargar los momentos ocultos';

  @override
  String get hidden_moment_unknown_author => 'Personaje desconocido';

  @override
  String get hidden_moment_no_preview =>
      'Este momento no tiene contenido para vista previa';

  @override
  String get unhide_moment_title => '¿Mostrar de nuevo?';

  @override
  String get unhide_moment_content =>
      'Una vez mostrado de nuevo, si esta publicación aún existe, podría volver a aparecer en tu Muro en el futuro.';

  @override
  String get unhide_moment_action => 'Mostrar de nuevo';

  @override
  String get unhide_moment_success => 'Se ha vuelto a mostrar con éxito';

  @override
  String get report_moment_title => 'Denunciar este Momento';

  @override
  String get report_moment_content =>
      '¿Confirmas que quieres denunciar este momento al equipo de administración? El contenido malicioso se ocultará o eliminará.';

  @override
  String get report_confirm_button => 'Confirmar denuncia';

  @override
  String get report_success_message =>
      'Hemos recibido tu denuncia. El equipo de revisión intervendrá y se encargará de ello lo antes posible.';

  @override
  String get accountDeletionSubmittedTitle =>
      'Solicitud de eliminación de cuenta enviada';

  @override
  String get accountDeletionSubmittedContent =>
      '¡Entendido! Mantendremos un período de gracia de 3 días para tu cuenta.\n\nSi deseas cancelar la eliminación, solo debes volver a iniciar sesión dentro del plazo para recuperar tu cuenta.';

  @override
  String get restoreAccountDialogTitle => 'Solicitud de eliminación de cuenta';

  @override
  String get restoreAccountDialogContent =>
      'Tu cuenta está actualmente pendiente de eliminación.\n\nSi continúas con el inicio de sesión, se cancelará la solicitud de eliminación y se restaurará tu cuenta.';

  @override
  String get cancelLoginButton => 'Cancelar inicio de sesión';

  @override
  String get restoreAccountButton => 'Restaurar cuenta';

  @override
  String get voice_preview => 'Reproducir audio';

  @override
  String get voice_preview_failed => 'Error al reproducir el audio';

  @override
  String get characterBannerSectionTitle =>
      'Banner de la página principal del personaje';

  @override
  String get characterBannerDescription => 'Descripción del banner';

  @override
  String get characterBannerRemove => 'Eliminar';

  @override
  String get characterBannerSelect => 'Seleccionar imagen de banner';

  @override
  String get characterBannerChange => 'Cambiar imagen de banner';

  @override
  String get characterBannerSpecs =>
      'Proporción recomendada 16:9, resolución recomendada 1920 × 1080';

  @override
  String get characterBannerDefaultHint =>
      'Si no se establece, la página principal usará automáticamente la imagen principal del personaje.';

  @override
  String get characterBannerHelpContent =>
      'El banner se muestra en el área horizontal grande de la página del personaje.\n\nSe recomienda usar una imagen horizontal de 16:9, como 1920 × 1080.\n\nColoca los sujetos y rostros principales cerca del centro para evitar recortes en diferentes tamaños de pantalla.\n\nSi no se configura un banner, el sistema usará automáticamente la imagen principal del personaje.';

  @override
  String get first_meeting_title => 'Primer encuentro';

  @override
  String get common_delete_network_failed =>
      'Error al eliminar. Por favor, comprueba tu conexión de red e inténtalo de nuevo';

  @override
  String get common_operation_failed_retry =>
      'Error en la operación. Por favor, inténtalo de nuevo más tarde';

  @override
  String exclusive_photo_number(int number) {
    return 'Foto exclusiva $number';
  }

  @override
  String get unlock_after_affection_increase =>
      'Se desbloquea al aumentar el Nivel de Afecto';

  @override
  String get first_meeting_empty => 'Primer encuentro, aún por comenzar...';

  @override
  String photo_load_failed(String error) {
    return 'Error al cargar la foto: $error';
  }

  @override
  String get add_friend_failed_retry =>
      'Error al añadir amigo. Por favor, inténtalo de nuevo más tarde.';

  @override
  String get remove_friend => 'Eliminar amigo';

  @override
  String get report_character => 'Denunciar personaje';

  @override
  String get block_character => 'Bloquear personaje';

  @override
  String get daily_encounter => 'Encuentro diario';

  @override
  String get discovery_hall => 'Sala de exploración';

  @override
  String get latest_recommendation => 'Últimas recomendaciones';

  @override
  String get popular_ranking => 'Clasificación de popularidad';

  @override
  String get character_features => 'Rasgos del personaje';

  @override
  String get featured_new_star => 'Estrella naciente · Recomendado';

  @override
  String get recently_added_characters => 'Personajes añadidos recientemente';

  @override
  String get no_tag_data => 'No hay datos de etiquetas por el momento~';

  @override
  String get no_character_with_tag =>
      'No se encontraron personajes con esta etiqueta';

  @override
  String get voice_search_failed_retry =>
      'Error al buscar voz. Por favor, inténtalo de nuevo';

  @override
  String get voice_search_incomplete_retry =>
      'Búsqueda incompleta. Por favor, inténtalo de nuevo más tarde';

  @override
  String get voice_data_incomplete => 'Los datos de voz están incompletos';

  @override
  String get voice_generation_failed_retry =>
      'Error al generar la voz. Por favor, inténtalo de nuevo más tarde';

  @override
  String get voice_playback_failed_retry =>
      'Error al reproducir la voz. Por favor, inténtalo de nuevo';

  @override
  String get selected_voice_data_incomplete =>
      'Los datos de la voz seleccionada están incompletos';

  @override
  String get private_voice_user_not_found =>
      'Usuario no encontrado. No se puede actualizar la voz del personaje privado';

  @override
  String get voice_selected_character_save_failed =>
      'Voz seleccionada, pero ocurrió un error al guardar los datos del personaje';

  @override
  String get voice_binding_failed => 'Error al vincular la voz';

  @override
  String get play_voice_tooltip => 'Reproducir audio';

  @override
  String get avatar_label => 'Avatar';

  @override
  String get message_preview_image => '[Imagen]';

  @override
  String get message_preview_recording => '[Grabación]';

  @override
  String get message_preview_voice => '[Mensaje de voz]';

  @override
  String get send_failed_retry =>
      'Error al enviar. Por favor, inténtalo de nuevo más tarde';

  @override
  String get media_upload_failed_retry =>
      'Error al subir archivos multimedia. Por favor, inténtalo de nuevo';

  @override
  String get ai_thinking_too_long =>
      'Parece estar sumido en sus pensamientos. Por favor, inténtalo más tarde...';

  @override
  String get ai_reply_in_progress =>
      'Está respondiendo. Por favor, espera un momento y no reenvíes';

  @override
  String get ai_response_blocked =>
      'Sus pensamientos se vieron interrumpidos. ¡Intenta decirlo de forma más amable!';

  @override
  String get microphone_permission_required =>
      'Se requiere permiso de micrófono para grabar';

  @override
  String get no_recording_to_send => 'No hay ninguna grabación para enviar';

  @override
  String get voice_uploading => 'Subiendo mensaje de voz...';

  @override
  String get change_watermark_color => 'Cambiar color de marca de agua';

  @override
  String get other_party_typing => 'La otra persona está escribiendo...';

  @override
  String get chat_input_hint => 'Escribe un mensaje...';

  @override
  String get regenerate_sync_failed =>
      'Error al sincronizar el recuento de regeneración. Inténtalo de nuevo';

  @override
  String get creator_public_works => 'Obras públicas';

  @override
  String get creator_received_likes => 'Me gusta recibidos';

  @override
  String get about_me => 'Sobre mí';

  @override
  String get moment_input_hint => 'Comparte lo que sientes...';

  @override
  String character_play_count(int count) {
    return 'Partidas: $count';
  }

  @override
  String tag_page_title(String tag) {
    return 'Etiqueta: #$tag';
  }

  @override
  String voice_preview_failed_detail(String code, String message) {
    return 'Error en la vista previa de voz: $code $message';
  }

  @override
  String messages_deleted_success(int count) {
    return 'Se eliminaron correctamente $count mensajes';
  }

  @override
  String creator_work_load_failed(String error) {
    return 'Error al cargar las obras: $error';
  }

  @override
  String age_years_old(String age) {
    return '$age años';
  }

  @override
  String deleteFailedMessage(String error) {
    return 'Error al eliminar: $error';
  }

  @override
  String loadCharacterDataFailed(String error) {
    return 'Error al cargar los datos del personaje: $error';
  }

  @override
  String get draftAvatarLoadFailed => 'Error al cargar el avatar en borrador:';

  @override
  String get unnamedCreator => 'Creador sin nombre';

  @override
  String get profileNotYetFilled => 'Biografía aún no completada';

  @override
  String get reportImageSizeLimit =>
      'El tamaño de la imagen no puede superar los 10 MB';

  @override
  String reportImageSelectFailed(String error) {
    return 'Error al seleccionar la imagen del reporte: $error';
  }

  @override
  String get reportImageCannotSelect =>
      'No se puede seleccionar la imagen. Inténtalo de nuevo más tarde';

  @override
  String get reportLoginRequired => 'Inicia sesión antes de enviar un reporte';

  @override
  String get reportAnonymousPlayer => 'Jugador anónimo';

  @override
  String get reportSendSuccess =>
      'Reporte enviado con éxito. ¡Gracias por tus comentarios!';

  @override
  String reportSendFailed(String error) {
    return 'Error al enviar el reporte de jugador: $error';
  }

  @override
  String get reportNetworkFailed =>
      'Error al enviar. Por favor, comprueba tu red e inténtalo de nuevo';

  @override
  String get reportAttachImageLabel => 'Adjuntar imagen (Opcional)';

  @override
  String get reportAttachImageHint =>
      'Al reportar errores o falta de saldo, adjuntar capturas de pantalla ayuda a nuestro equipo a verificar el problema.';

  @override
  String get reportOpeningAlbum => 'Abriendo galería de fotos...';

  @override
  String get reportSelectFromAlbum => 'Seleccionar de la galería';

  @override
  String get reportSending => 'Enviando...';

  @override
  String get reportSubmit => 'Enviar reporte';

  @override
  String get reportRemoveImage => 'Eliminar imagen';

  @override
  String get reportImageSelected => 'Imagen seleccionada';

  @override
  String get reportChangeImage => 'Cambiar';

  @override
  String get reloadTranslation => 'Recargar traducción';

  @override
  String get guideNotAvailableInLanguage =>
      'La guía de juego no está disponible en este idioma actualmente; se muestra en chino tradicional de forma temporal.';

  @override
  String get clearSearch => 'Borrar búsqueda';

  @override
  String get memoPermissionWarning =>
      'El permiso de notificaciones no está activado. La nota se guardará, pero no se mostrarán recordatorios.';

  @override
  String memoSavedWithNotification(String name) {
    return '¡Nota guardada! ¡$name te lo recordará!';
  }

  @override
  String get memoSavedNoPermission =>
      'Nota guardada, pero el permiso de notificaciones no está activado.';

  @override
  String memoUpdatedWithNotification(String name) {
    return '¡Nota actualizada! ¡$name te lo recordará!';
  }

  @override
  String get memoUpdatedNoPermission =>
      'Nota actualizada, pero no hay permiso de notificaciones actualmente.';

  @override
  String dataLoadError(String error) {
    return 'Ocurrió un error al cargar los datos: $error';
  }

  @override
  String loadFailed(String error) {
    return 'Error al cargar: $error';
  }

  @override
  String get dateFormatMonthDay => 'd \'de\' MMM';

  @override
  String get timeFormatHourMinute => 'HH:mm';

  @override
  String get likeFeedPrompt =>
      '¿Te gusta esta publicación? ¡Muéstrale tu cariño!';

  @override
  String get saveFeedPocket =>
      'Guarda momentos especiales discretamente en tu bolsillo.';

  @override
  String get newComment => 'Nuevo comentario';

  @override
  String get someFriend => 'Un amigo';

  @override
  String get myBackpackAndPrivileges => 'Mi mochila y privilegios';

  @override
  String get currentRomanticBond => 'Vínculo romántico acumulado actual';

  @override
  String get physicalGiftBoxUnlockStatus =>
      'Estado de desbloqueo de la caja de regalo física:';

  @override
  String get topLovePhysicalVipBox =>
      'Caja de regalo VIP exclusiva [Amor Supremo]';

  @override
  String get physicalGiftBoxContents =>
      'Incluye: Carta escrita a mano + Peluche del personaje + Carta de agradecimiento oficial';

  @override
  String get modifyShippingAddress => 'Modificar dirección de envío';

  @override
  String get addressUnlockedFillNow =>
      '¡Desbloqueado! Toca aquí para completar los datos de envío';

  @override
  String get addressSuccessfullyRegistered =>
      '¡Has registrado tu dirección con éxito! ¡La prepararemos lo antes posible!';

  @override
  String amountNeededForPhysicalPrize(String amount) {
    return '¡Faltan NT\$ $amount para desbloquear el gran premio físico!';
  }

  @override
  String get avatarFrameHint =>
      'Pista: Puedes consultar y equiparte otros aspectos digitales y marcos en la tienda o ajustes.';

  @override
  String get closeButton => 'Cerrar';

  @override
  String get physicalGiftBoxUnlockTitle =>
      'Desbloqueo de la caja de regalo física [Amor Supremo]';

  @override
  String get physicalGiftBoxUnlockThanks =>
      '¡Gracias por tu apoyo incondicional a Lian Lian Shi Guang!';

  @override
  String get physicalGiftBoxUnlockPrompt =>
      'Completa los siguientes datos de envío para enviarte la carta escrita a mano y el peluche del personaje:';

  @override
  String get recipientRealName => 'Nombre real del destinatario';

  @override
  String get contactPhone => 'Teléfono de contacto';

  @override
  String get fullShippingAddress =>
      'Dirección completa de envío (con código postal)';

  @override
  String get desiredCharacterDollName =>
      'Nombre del peluche del personaje deseado';

  @override
  String get characterNameExample => 'Ej.: Nombre del personaje deseado';

  @override
  String get fillLater => 'Rellenar más tarde';

  @override
  String get fillCompleteAddressAndRoleHint =>
      '¡Por favor, completa los datos de envío y el nombre de tu personaje deseado!';

  @override
  String get shippingInfoSubmittedSuccess =>
      '¡Datos de envío enviados con éxito! ¡Espera nuestra sorpresa física!';

  @override
  String get confirmSubmit => 'Confirmar y enviar';

  @override
  String get aboutMe => 'Sobre mí';

  @override
  String get myBackpack => 'Mi mochila';

  @override
  String get ownerExclusiveArea => 'Área exclusiva del propietario';

  @override
  String get enterShiguangAdminBackend =>
      'Entrar al panel de administración de Lian Lian Shi Guang';

  @override
  String get errorOccurred => 'Ha ocurrido un error';

  @override
  String get creatorGuidelines => 'Normas para creadores';

  @override
  String get playGuide => 'Guía de juego';

  @override
  String get lianlianShiguang => 'Lian Lian Shi Guang';

  @override
  String get copyrightNotice => '© 2026 Mo Yu Bai';

  @override
  String get cumulativeBenefits => 'Beneficios acumulados';

  @override
  String get perkFirstEncounter => 'Primer Encuentro';

  @override
  String get perkFirstEncounterReward => '20 Flores + Título novato exclusivo';

  @override
  String get perkGlimmerThrob => 'Destello Palpitante';

  @override
  String get perkGlimmerThrobReward =>
      'Marco de avatar exclusivo [Destello Palpitante]';

  @override
  String get perkStarryWhisper => 'Susurro Estelar';

  @override
  String get perkStarryWhisperReward => 'Burbuja de chat exclusiva + 50 Flores';

  @override
  String get perkRomanticSunset => 'Atardecer Romántico';

  @override
  String get perkRomanticSunsetReward => 'Icono de app personalizado';

  @override
  String get perkHeartbeat => 'Latido del Corazón';

  @override
  String get perkHeartbeatReward => 'Efecto al tocar la pantalla + 100 Flores';

  @override
  String get perkEternalVow => 'Voto Eterno';

  @override
  String get perkEternalVowReward =>
      'Marco de avatar animado avanzado + 200 Flores';

  @override
  String get perkSoulIntersection => 'Intersección de Almas';

  @override
  String get perkSoulIntersectionReward =>
      'Efecto de burbuja animada + Título avanzado exclusivo';

  @override
  String get perkExclusiveWait => 'Devoción Exclusiva';

  @override
  String get perkExclusiveWaitReward =>
      'Placa con nombre animada VIP + 500 Flores';

  @override
  String get perkBrilliantGalaxy => 'Galaxia Brillante';

  @override
  String get perkBrilliantGalaxyReward =>
      'Efecto de entrada exclusivo + Atención al cliente dedicada';

  @override
  String get perkTopBeloved => 'Amor Supremo';

  @override
  String get perkTopBelovedReward => 'Caja de regalo VIP exclusiva física';

  @override
  String get cumulativeRomanticBond => 'Vínculo romántico acumulado';

  @override
  String get allTopPrivilegesUnlocked =>
      '¡Has desbloqueado todos los privilegios superiores!';

  @override
  String rechargeAmountForNextTier(String amount) {
    return 'Recarga NT\$ $amount más para desbloquear el siguiente nivel';
  }

  @override
  String get storyContentCannotBeEmpty =>
      'El contenido de la historia no puede estar vacío';

  @override
  String get writeYourStoryHint => 'Escribe tu historia...';

  @override
  String get characterBannerTitle =>
      'Banner de la página principal del personaje';

  @override
  String get mailDeleteTitle => 'Eliminar mensajes';

  @override
  String mailDeleteConfirm(int count) {
    return '¿Seguro que quieres eliminar $count mensajes?\nNo se pueden recuperar después de eliminarlos.';
  }

  @override
  String mailDeleteSuccess(int count) {
    return 'Se eliminaron $count mensajes';
  }

  @override
  String get mailDeleteFailed =>
      'No se pudieron eliminar. Inténtalo de nuevo más tarde.';

  @override
  String get mailCancelSelection => 'Cancelar selección';

  @override
  String mailSelectedCount(int count) {
    return '$count seleccionados';
  }

  @override
  String get moreOptions => 'Más';

  @override
  String mailDeleteSelected(int count) {
    return 'Eliminar $count mensajes';
  }

  @override
  String get officialManagementTeam => 'Equipo de administración de LoveyDovey';

  @override
  String get rewardCampaignTitle => 'Regalo del evento';

  @override
  String get rewardCampaignMissingData =>
      'A este mensaje de regalo le faltan datos del evento. Inténtalo de nuevo más tarde.';

  @override
  String rewardCampaignClaimSuccess(int amount) {
    return 'Has recibido $amount Flores';
  }

  @override
  String get rewardCampaignAlreadyClaimed => 'Este regalo ya se ha recibido';

  @override
  String get rewardCampaignClaimFailed =>
      'No se pudo recibir. Inténtalo de nuevo más tarde.';

  @override
  String get rewardCampaignContains => 'Este mensaje contiene';

  @override
  String rewardCampaignFlowerAmount(int amount) {
    return '$amount Flores';
  }

  @override
  String rewardCampaignDeadline(String date) {
    return 'Fecha límite para recibirlo: $date';
  }

  @override
  String get rewardCampaignClaiming => 'Recibiendo…';

  @override
  String get rewardCampaignClaimed => 'Recibido';

  @override
  String get rewardCampaignEnded => 'El evento ha finalizado';

  @override
  String get rewardCampaignClaimButton => 'Recibir regalo';

  @override
  String get mailDetailTitle => 'Mensaje';

  @override
  String mailSender(String name) {
    return 'Remitente: $name';
  }

  @override
  String get mailCaseNumber => 'Número de caso';

  @override
  String get mailCopyCaseNumber => 'Copiar número de caso';

  @override
  String get mailCaseNumberCopied => 'Número de caso copiado';

  @override
  String get profilePageAboutMe => 'Sobre mí';

  @override
  String get profilePageTabBio => 'Biografía';

  @override
  String get profilePageTabCharacters => 'Personajes';

  @override
  String get profilePageTabMoments => 'Publicaciones';

  @override
  String get profilePageEditProfile => 'Editar perfil';

  @override
  String get profilePageFriends => 'Amigos';

  @override
  String get profilePageWorks => 'Obras';

  @override
  String get profilePageFollowing => 'Siguiendo';

  @override
  String get profilePageFollowers => 'Seguidores';

  @override
  String get profilePageHeartbeatDiary => 'Diario del corazón';

  @override
  String get profilePageEditCharacter => 'Editar personaje';

  @override
  String get profilePagePreviewCharacter =>
      'Vista previa del perfil del personaje';

  @override
  String get profilePageNoBio => 'Aún no hay biografía';

  @override
  String get profilePageNoBioHint => 'Toca para escribir algo sobre ti.';

  @override
  String get profilePageCreateCharacter => 'Crear un personaje nuevo';

  @override
  String get profilePageNoCharacters => 'Aún no has creado personajes';

  @override
  String get profilePageNoCharactersHint =>
      'Empieza a crear tu primer personaje.';

  @override
  String get profilePageCharacterActions => 'Acciones del personaje';

  @override
  String get profilePagePublic => 'Público';

  @override
  String get profilePagePrivate => 'Privado';

  @override
  String get profilePageCreator => 'Creador';

  @override
  String get profilePageSelectPostingIdentity =>
      'Seleccionar identidad de publicación';

  @override
  String get profilePagePostAsCreator => 'Publicar como creador';

  @override
  String get profilePagePublicCharacter => 'Personaje público';

  @override
  String get profilePagePrivateCharacter => 'Personaje privado';

  @override
  String get profilePagePleaseSignIn => 'Inicia sesión primero';

  @override
  String get profilePagePublishMoment => 'Publicar';

  @override
  String get profilePageFilterAll => 'Todo';

  @override
  String get profilePageFilterCreator => 'Yo';

  @override
  String get profilePageFilterCharacter => 'Personajes';

  @override
  String get profilePageMomentsLoadFailed =>
      'No se pudieron cargar las publicaciones';

  @override
  String get profilePageTryAgainLater => 'Inténtalo de nuevo más tarde.';

  @override
  String get profilePageNoCreatorMoments => 'Aún no has publicado nada';

  @override
  String get profilePageNoCreatorMomentsHint =>
      'El contenido publicado como creador aparecerá aquí.';

  @override
  String get profilePageNoCharacterMoments =>
      'Tus personajes aún no han publicado nada';

  @override
  String get profilePageNoCharacterMomentsHint =>
      'El contenido publicado como personaje aparecerá aquí.';

  @override
  String get profilePageNoMoments => 'Aún no hay publicaciones';

  @override
  String get profilePageNoMomentsHint =>
      'Las publicaciones tuyas y de tus personajes aparecerán aquí.';

  @override
  String get profilePageDeleteMomentTitle => 'Eliminar publicación';

  @override
  String get profilePageDeleteMomentConfirm =>
      '¿Seguro que quieres eliminar permanentemente esta publicación?';

  @override
  String get profilePageCancel => 'Cancelar';

  @override
  String get profilePageDelete => 'Eliminar';

  @override
  String get profilePageMomentDeleted => 'Publicación eliminada';

  @override
  String get profilePageDeleteFailed =>
      'No se pudo eliminar. Inténtalo de nuevo más tarde.';

  @override
  String get profilePageReferralCompleted => 'Invitación estelar completada';

  @override
  String profilePageInviter(String inviterId) {
    return 'Invitador: $inviterId';
  }

  @override
  String get profilePageReferralRewardReceived =>
      'Ambas partes han recibido 50 Flores';

  @override
  String get profilePageClaimed => 'Recibido';

  @override
  String profilePageInviterBound(String inviterId) {
    return 'Invitador vinculado: $inviterId';
  }

  @override
  String get profilePageReferralProgressHint =>
      'Después de completar 15 mensajes de chat, ambas partes recibirán 50 Flores cada una';

  @override
  String get profilePageAlreadyCheckedIn =>
      'Ya has registrado tu asistencia hoy';

  @override
  String get profilePageReferralBindFailed =>
      'No se pudo realizar la vinculación. Inténtalo de nuevo más tarde.';

  @override
  String get profilePageCharacterNotFound =>
      'No se encontraron los datos de este personaje';

  @override
  String get periodGuideTitle => '¿Cómo se usa el diario menstrual?';

  @override
  String get periodGuideContent =>
      '① Primero, selecciona una fecha en el calendario.\n② Selecciona «Empezó hoy», «Aún tengo el periodo» o «Terminó hoy».\n③ Selecciona tu estado de ánimo y condición física del día. También puedes añadir tus propias notas.\n④ Pulsa Guardar para que el personaje pueda comprender cómo te sientes hoy mientras habla contigo.\n\nLas fechas previstas se ajustarán según tu historial y solo sirven como referencia para tu registro personal.';

  @override
  String get periodGotIt => 'Entendido';

  @override
  String get periodSelectAtLeastOne =>
      'Selecciona al menos un elemento para registrar';

  @override
  String get periodFutureDateError =>
      'No se puede marcar el estado del periodo en una fecha futura.';

  @override
  String get periodAlreadyOngoingError =>
      'Ya hay un periodo en curso. Finalízalo primero.';

  @override
  String get periodNoOngoingError =>
      'Actualmente no hay ningún periodo en curso. Selecciona primero «Empezó hoy».';

  @override
  String get periodBeforeStartError =>
      'La fecha no puede ser anterior al inicio del periodo actual.';

  @override
  String get periodEndBeforeStartError =>
      'La fecha de finalización no puede ser anterior a la fecha de inicio.';

  @override
  String periodRecordSaved(String date) {
    return 'Se guardó el registro del $date';
  }

  @override
  String get periodSaveFailed =>
      'No se pudo guardar. Inténtalo de nuevo más tarde.';

  @override
  String get periodDeleteTitle => '¿Eliminar este registro menstrual?';

  @override
  String get periodDeleteContent =>
      'Después de eliminarlo, se volverán a calcular el promedio del ciclo y la próxima predicción.';

  @override
  String get periodCancel => 'Cancelar';

  @override
  String get periodDelete => 'Eliminar';

  @override
  String get periodNoOngoing => 'Actualmente no hay ningún periodo en curso';

  @override
  String periodDayCount(int count) {
    return 'Día $count del periodo';
  }

  @override
  String get periodHelp => 'Cómo usarlo';

  @override
  String get periodAverageCycle => 'Ciclo promedio';

  @override
  String get periodAverageDuration => 'Duración promedio';

  @override
  String periodDays(int count) {
    return '$count días';
  }

  @override
  String get periodNextPrediction => 'Próxima predicción';

  @override
  String get periodCalculatedAfterRecording =>
      'Se calculará después del registro';

  @override
  String get periodInsufficientData =>
      'Actualmente no hay suficientes datos. Por ahora, se calculará usando un ciclo de 28 días y un periodo de 5 días.';

  @override
  String get periodPredictionDisclaimer =>
      'La predicción se basa en los registros existentes. Las fechas solo sirven como referencia para tu registro personal.';

  @override
  String get periodStartedToday => 'Empezó hoy';

  @override
  String get periodStillOngoing => 'Aún tengo el periodo';

  @override
  String get periodEndedToday => 'Terminó hoy';

  @override
  String get periodDateNotReached => 'Ese día todavía no ha llegado～';

  @override
  String get periodDateBeforeStart =>
      'Esta fecha es anterior al inicio del periodo actual.';

  @override
  String get periodMoodOkay => 'Bastante bien';

  @override
  String get periodMoodHappy => 'Feliz';

  @override
  String get periodMoodLow => 'Desanimada';

  @override
  String get periodMoodUnwell => 'Malestar';

  @override
  String get periodMoodIrritable => 'Irritable';

  @override
  String get periodMoodTired => 'Cansada';

  @override
  String get periodMoodAnxious => 'Ansiosa';

  @override
  String get periodSymptomAbdominalPain => 'Dolor abdominal';

  @override
  String get periodSymptomLowerBackPain => 'Dolor lumbar';

  @override
  String get periodSymptomHeadache => 'Dolor de cabeza';

  @override
  String get periodSymptomBreastTenderness => 'Sensibilidad en los senos';

  @override
  String get periodSymptomSwelling => 'Hinchazón';

  @override
  String get periodSymptomSleepy => 'Somnolencia';

  @override
  String get periodSymptomIncreasedAppetite => 'Aumento del apetito';

  @override
  String get periodSymptomDigestiveDiscomfort => 'Malestar digestivo';

  @override
  String periodDiaryTitle(String characterName) {
    return 'El diario atento de $characterName';
  }

  @override
  String get periodLoadFailed =>
      'No se pudieron cargar los registros. Inténtalo de nuevo más tarde.';

  @override
  String get periodWeekdaySun => 'Dom';

  @override
  String get periodWeekdayMon => 'Lun';

  @override
  String get periodWeekdayTue => 'Mar';

  @override
  String get periodWeekdayWed => 'Mié';

  @override
  String get periodWeekdayThu => 'Jue';

  @override
  String get periodWeekdayFri => 'Vie';

  @override
  String get periodWeekdaySat => 'Sáb';

  @override
  String get periodSaveInstruction =>
      'Después de seleccionar un estado, pulsa «Guardar el registro de hoy» en la parte inferior para guardarlo.';

  @override
  String get periodTodayMood =>
      'Estado de ánimo de hoy (puedes seleccionar varios)';

  @override
  String get periodMoodDescription =>
      'Estas son anotaciones del diario de ese día, no iconos que se muestran en el calendario.';

  @override
  String get periodOtherMood => 'Otro estado de ánimo';

  @override
  String get periodOtherMoodHint => 'Por ejemplo: herida, insegura……';

  @override
  String get periodTodaySymptoms =>
      'Estado físico de hoy (puedes seleccionar varios)';

  @override
  String get periodOtherSymptom => 'Otro estado físico';

  @override
  String get periodOtherSymptomHint =>
      'Por ejemplo: sensación de frío, falta de apetito……';

  @override
  String periodNoteForCharacter(String characterName) {
    return 'Lo que quieres que sepa $characterName (opcional)';
  }

  @override
  String get periodNoteHint =>
      'Por ejemplo: hoy quiero descansar tranquilamente y no quiero que me presionen……';

  @override
  String get periodSaving => 'Guardando…';

  @override
  String get periodSaveToday => 'Guardar el registro de hoy';

  @override
  String get periodHistory => 'Historial menstrual';

  @override
  String get periodOngoing => 'En curso';

  @override
  String periodTotalDays(int count) {
    return '$count días en total';
  }

  @override
  String get periodDeleteRecord => 'Eliminar registro';

  @override
  String get privateProfilePleaseSignIn => 'Inicia sesión primero';

  @override
  String privateProfileLoreLoadFailed(String error) {
    return 'No se pudieron cargar los Fragmentos de Memoria: $error';
  }

  @override
  String privateProfileWriteNewLore(int count, int limit) {
    return 'Escribir un nuevo Fragmento de Memoria ($count / $limit)';
  }

  @override
  String get privateProfileNoLore => 'Aún no hay Fragmentos de Memoria';

  @override
  String get privateProfileNoLoreHint =>
      'Aquí puedes organizar configuraciones de prueba, pistas de la historia y recuerdos importantes del personaje.';

  @override
  String get privateProfileUntitledLore => 'Fragmento sin título';

  @override
  String get privateProfileEdit => 'Editar';

  @override
  String get privateProfileDelete => 'Eliminar';

  @override
  String get privateProfileAddLore => 'Añadir Fragmento de Memoria';

  @override
  String get privateProfileLoreTitle => 'Título';

  @override
  String get privateProfileLoreTeaser => 'Pista breve';

  @override
  String get privateProfileLoreContent => 'Contenido completo';

  @override
  String get privateProfileLockLore => 'Bloquear fragmento';

  @override
  String get privateProfileLockLoreHint =>
      'Actualmente, los personajes privados solo son visibles para sus creadores. Este campo se conservará para utilizarlo si el personaje se hace público.';

  @override
  String get privateProfileCancel => 'Cancelar';

  @override
  String get privateProfileTitleContentRequired =>
      'Introduce el título y el contenido';

  @override
  String get privateProfileLoreAdded => 'Fragmento de Memoria añadido';

  @override
  String get privateProfileAddFailed =>
      'No se pudo añadir. Inténtalo de nuevo más tarde.';

  @override
  String get privateProfilePublish => 'Publicar';

  @override
  String get privateProfileDeleteLoreTitle => 'Eliminar Fragmento de Memoria';

  @override
  String get privateProfileDeleteLoreConfirm =>
      '¿Seguro que quieres eliminar permanentemente este Fragmento de Memoria?';

  @override
  String get privateProfileLoreDeleted => 'Fragmento de Memoria eliminado';

  @override
  String get privateProfileDeleteFailed =>
      'No se pudo eliminar. Inténtalo de nuevo más tarde.';

  @override
  String get privateProfileEditLore => 'Editar Fragmento de Memoria';

  @override
  String get privateProfileSave => 'Guardar';

  @override
  String get editProfileBirthdayReminderTitle => 'Un pequeño recordatorio';

  @override
  String get editProfileBirthdayReminderContent =>
      'Tu cumpleaños influirá en las felicitaciones de los personajes, los regalos de cumpleaños y los eventos relacionados.\n\nTe recomendamos confirmar tu cumpleaños antes de completar la configuración\npara evitar que se vean afectadas las futuras recompensas de cumpleaños.';

  @override
  String get editProfileGotIt => 'Entendido';

  @override
  String get editProfileBirthdayConfirmTitle => 'Confirmar cumpleaños';

  @override
  String get editProfileBirthdayConfirmContent =>
      'Comprueba que tu cumpleaños sea correcto.\n\nTu cumpleaños se utilizará para las felicitaciones, los regalos de cumpleaños y los eventos relacionados.\n\nPara evitar que las recompensas de cumpleaños se reciban más de una vez, no podrás volver a modificar tu cumpleaños después de completar la configuración.\n\n¿Seguro que quieres usar este cumpleaños?';

  @override
  String get editProfileReturnToEdit => 'Volver a editar';

  @override
  String get editProfileConfirmSetting => 'Confirmar';

  @override
  String get editProfileDefaultNickname => 'Viajero recién llegado';

  @override
  String get editProfileNoChanges => 'No hay cambios que guardar';

  @override
  String editProfileCreateFailed(String error) {
    return 'No se pudieron crear los datos: $error';
  }

  @override
  String editProfileAvatarNumber(int number) {
    return 'Avatar $number';
  }

  @override
  String get editProfileImageSelectionFailed =>
      'No se pudo seleccionar la imagen. Selecciona otra.';

  @override
  String get editProfileCancel => 'Cancelar';

  @override
  String get editProfileConfirm => 'Confirmar';

  @override
  String get editProfileImageProcessingFailed =>
      'No se pudo procesar la imagen. Selecciona otra.';

  @override
  String editProfileLoadFailed(String error) {
    return 'No se pudieron cargar los datos: $error';
  }

  @override
  String get editProfileBioLabel => 'Biografía';

  @override
  String get editProfileBioHelper =>
      'Preséntate brevemente o describe tu estilo creativo';

  @override
  String get editProfileBioHint =>
      'Por ejemplo: me gusta crear personajes románticos de fantasía, obsesivos e inmersivos.';

  @override
  String get editProfileUserNotFound => 'No se encontró al usuario';

  @override
  String get editProfileGenerateIdFailed =>
      'No se pudo generar el ID de jugador. Inténtalo de nuevo.';

  @override
  String get editProfileSignedInUserNotFound =>
      'No se encontró al usuario que ha iniciado sesión';

  @override
  String editProfileAvatarReadFailed(int statusCode) {
    return 'No se pudo cargar el avatar. Código de estado: $statusCode';
  }

  @override
  String editProfileAvatarFileNotFound(String path) {
    return 'No se encontró el archivo de avatar seleccionado: $path';
  }

  @override
  String get editProfileAvatarEmpty =>
      'Los datos de la imagen del avatar están vacíos';

  @override
  String get chatPageSendFailed =>
      'No se pudo enviar. Inténtalo de nuevo más tarde';

  @override
  String get chatPageRegenerateFailed =>
      'No se pudo volver a generar. El mensaje original se ha conservado. Inténtalo de nuevo.';

  @override
  String get chatPageRegenerating => 'Pensando de nuevo...';

  @override
  String get chatPageThinkingTooLong =>
      'Parece estar absorto en sus pensamientos. Inténtalo de nuevo más tarde……';

  @override
  String get chatPageAlreadyReplying =>
      'Está respondiendo. Espera un momento y no vuelvas a enviar el mensaje.';

  @override
  String get chatPageMediaUploadFailed =>
      'No se pudieron subir los archivos multimedia. Inténtalo de nuevo.';

  @override
  String get chatPageReportReceived =>
      'Gracias por tu reporte. Lo revisaremos lo antes posible.';

  @override
  String chatPageMessagesDeleted(int count) {
    return 'Se eliminaron correctamente $count mensajes';
  }

  @override
  String chatPageSelectPhotoFailed(String error) {
    return 'No se pudo seleccionar la foto: $error';
  }

  @override
  String get chatPageRecordingNotFound =>
      'No se encontró el archivo de grabación';

  @override
  String get chatPageRecordingEmpty => 'El archivo de grabación está vacío';

  @override
  String chatPageAudioPlaybackFailed(String error) {
    return 'No se pudo reproducir el audio: $error';
  }

  @override
  String get chatPageMicrophonePermissionRequired =>
      'Se necesita permiso para usar el micrófono y grabar audio';

  @override
  String chatPageStartRecordingFailed(String error) {
    return 'No se pudo iniciar la grabación: $error';
  }

  @override
  String get chatPageRecordingCreationFailed =>
      'No se pudo crear el archivo de grabación. Vuelve a grabarlo.';

  @override
  String chatPageRecordingFailed(String error) {
    return 'No se pudo grabar: $error';
  }

  @override
  String get chatPageRecordingNotFoundRetry =>
      'No se encontró el archivo de grabación. Vuelve a grabarlo.';

  @override
  String get chatPageRecordingEmptyRetry =>
      'El archivo de grabación está vacío. Vuelve a grabarlo.';

  @override
  String get chatPageNoRecordingToSend =>
      'No hay ninguna grabación para enviar';

  @override
  String chatPagePointCost(int count) {
    return '$count puntos';
  }

  @override
  String get chatPageVoiceUploading => 'Subiendo grabación de voz……';

  @override
  String get chatPageChangeWatermarkColor =>
      'Cambiar el color de la marca de agua';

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
      'Selecciona un personaje secundario.';

  @override
  String get characterEditSelectGender => 'Selecciona el género del personaje.';

  @override
  String get characterEditCharacterSettings => 'Configuración del personaje';

  @override
  String get characterEditWorldview => 'Ambientación del mundo';

  @override
  String get characterEditSettingsMinLength =>
      'La configuración del personaje debe contener al menos 10 caracteres.';

  @override
  String get characterEditWorldviewMinLength =>
      'La ambientación del mundo debe contener al menos 20 caracteres.';

  @override
  String get characterEditSupportingCharacters => 'Personajes secundarios';

  @override
  String get characterEditCharacterImage => 'Imagen del personaje';

  @override
  String get characterEditWorldviewHint =>
      'Describe el trasfondo, la historia, la época, las regiones, las facciones, los sistemas, la tecnología, la magia y las reglas del mundo.';

  @override
  String get characterEditSettingsHint =>
      'Describe la personalidad, los valores, la forma de pensar, las reacciones emocionales, los hábitos, la forma de hablar y las creencias fundamentales del personaje.';

  @override
  String get characterEditUnknownCharacter => 'Personaje desconocido';

  @override
  String get characterEditEditSupportingCharacter =>
      'Editar personaje secundario';

  @override
  String get characterEditAddSupportingCharacter =>
      'Añadir personaje secundario';

  @override
  String get characterEditSupportingCharacterName =>
      'Nombre del personaje secundario';

  @override
  String get characterEditGender => 'Género';

  @override
  String get characterEditMale => 'Masculino';

  @override
  String get characterEditFemale => 'Femenino';

  @override
  String get characterEditOther => 'Otro';

  @override
  String get characterEditAge => 'Edad';

  @override
  String get characterEditIdentityOccupation => 'Identidad／Profesión';

  @override
  String get characterEditRelationshipWithMain =>
      'Relación con el personaje principal';

  @override
  String get characterEditRelationshipHint =>
      'Describe su pasado, postura, sentimientos, secretos y relación actual con el personaje principal.';

  @override
  String get characterEditCharacterProfile => 'Perfil del personaje';

  @override
  String get characterEditCharacterProfileHint =>
      'Describe la personalidad, el aspecto, los hábitos, los valores, las habilidades, las preferencias, las aversiones y las experiencias importantes del personaje.';

  @override
  String get characterEditSpeakingStyle => 'Forma de hablar';

  @override
  String get characterEditSpeakingStyleHint =>
      'Por ejemplo: habla rápido, hace comentarios sarcásticos y habla directamente.';

  @override
  String get characterEditSupportingNameRequired =>
      'Introduce el nombre del personaje secundario.';

  @override
  String get characterEditSupportingGenderRequired =>
      'Selecciona el género del personaje secundario.';

  @override
  String get characterEditProfileRequired =>
      'Introduce el perfil del personaje.';

  @override
  String get characterEditRelationshipTooLong =>
      'La relación con el personaje principal supera los 1,500 caracteres.';

  @override
  String get characterEditProfileTooLong =>
      'El perfil del personaje supera los 1,500 caracteres.';

  @override
  String get characterEditSave => 'Guardar';

  @override
  String get characterEditAdd => 'Añadir';

  @override
  String get creatorProfileNoBio => 'Aún no hay biografía';

  @override
  String get creatorProfileNoBioHint =>
      'Este creador aún no ha añadido una presentación.';

  @override
  String get creatorProfileNoCreatorMoments =>
      'El creador aún no ha publicado nada';

  @override
  String get creatorProfileNoCreatorMomentsHint =>
      'El contenido público publicado como creador aparecerá aquí.';

  @override
  String get creatorProfileNoCharacterMoments =>
      'Los personajes del creador aún no han publicado nada';

  @override
  String get creatorProfileNoCharacterMomentsHint =>
      'El contenido publicado por los personajes públicos del creador aparecerá aquí.';

  @override
  String get creatorProfileNoPublicMoments =>
      'Aún no hay publicaciones públicas';

  @override
  String get creatorProfileNoPublicMomentsHint =>
      'Las publicaciones públicas del creador y sus personajes aparecerán aquí.';

  @override
  String get creatorProfilePublicWorks => 'Obras públicas';

  @override
  String get creatorProfileLikesReceived => 'Me gusta recibidos';

  @override
  String get creatorProfileFollow => 'Seguir';

  @override
  String get creatorProfileFollowing => 'Siguiendo';

  @override
  String get creatorProfileUnfollowed => 'Has dejado de seguir';

  @override
  String creatorProfileFollowedCreator(String creatorName) {
    return 'Ahora sigues a $creatorName';
  }

  @override
  String get creatorProfileOperationFailed =>
      'La operación no se pudo completar. Inténtalo de nuevo más tarde.';

  @override
  String creatorProfileWorksLoadFailed(String error) {
    return 'No se pudieron cargar las obras: $error';
  }

  @override
  String get characterProfileShareInvitation =>
      'Una invitación para conocerse de LoveyDovey';

  @override
  String characterProfileShareCreator(String creatorName) {
    return 'Creador: $creatorName';
  }

  @override
  String characterProfileShareMessage(String characterName) {
    return 'Busca «$characterName» en LoveyDovey y comienza una historia que solo les pertenece a ustedes.';
  }

  @override
  String get characterProfileInvitationLabel =>
      'Tarjeta de invitación del personaje';

  @override
  String characterProfileCardCreator(String creatorName) {
    return 'Creador  $creatorName';
  }

  @override
  String get characterProfileCardSearchHint =>
      'Busca al personaje y comienza el encuentro';

  @override
  String get characterProfileScanToDownload => 'Escanea para descargar';

  @override
  String characterProfileShareTitle(String characterName) {
    return 'Compartir el personaje «$characterName»';
  }

  @override
  String characterProfileShareSubject(String characterName) {
    return 'Conoce a $characterName en LoveyDovey';
  }

  @override
  String get characterProfileShareFailed =>
      'No se pudo crear la tarjeta de invitación. Inténtalo de nuevo más tarde.';

  @override
  String get characterProfilePrivateShareUnavailable =>
      'Actualmente no se pueden compartir personajes privados';

  @override
  String get characterProfileShareCard => 'Compartir tarjeta de invitación';

  @override
  String get characterProfileShareCharacter => 'Compartir personaje';

  @override
  String get characterProfileReportCharacter => 'Denunciar personaje';

  @override
  String get characterProfileTranslate => 'Traducir';

  @override
  String get loginMethodInfoTooltip =>
      'Información sobre los métodos de inicio de sesión';

  @override
  String get characterEditCoreSetting =>
      'Configuración principal del personaje';

  @override
  String get characterEditCoreSettingHint =>
      'Describe la personalidad del personaje, sus patrones de comportamiento, su manera de relacionarse con los demás y su forma de hablar.\n\nPor ejemplo: Parece frío y reservado, pero en realidad es muy atento. Mantiene la distancia con los desconocidos, cuida con sus acciones a la persona que le gusta, habla de manera breve y directa, y no utiliza apodos excesivamente dulces ni coquetos.';

  @override
  String get characterEditNameDescription =>
      'Este es el nombre público del personaje. El sistema generará automáticamente un nombre de usuario para el personaje una vez creado.';

  @override
  String get characterEditNameHint => 'Introduce el nombre del personaje';

  @override
  String get characterEditAgeDescription =>
      'Establece la edad del personaje. También puedes indicar su edad aparente según la ambientación.';

  @override
  String get characterEditAgeHint => 'Por ejemplo: 25';

  @override
  String get characterEditOccupationDescription =>
      'La identidad u ocupación actual del personaje, como estudiante, médico, caballero o empresario.';

  @override
  String get characterEditBirthdayDescription =>
      'Establece el cumpleaños del personaje con cuatro dígitos o utiliza una barra para separar el mes y el día.';

  @override
  String get characterEditBirthdayHint => 'Por ejemplo: 0825 o 08/25';

  @override
  String get characterEditHeightDescription =>
      'Establece la altura del personaje en centímetros.';

  @override
  String get characterEditHeightHint => 'Por ejemplo: 182';

  @override
  String get characterEditGenderDescription =>
      'El sistema utilizará los pronombres adecuados según el género del personaje.';

  @override
  String get characterEditAppearanceDescription =>
      'Describe los rasgos faciales, el peinado, la vestimenta y otras características físicas del personaje.';

  @override
  String get characterEditPlayerIdentityDescription =>
      'Establece la identidad del jugador en la historia, como asistente, compañero de clase o amigo de la infancia.';

  @override
  String get characterEditWorldviewDescription =>
      'Describe la época, el lugar, el contexto social y las reglas especiales de la historia. Este contenido se mostrará públicamente en la sección «Presentación del personaje» de la página del personaje, así que evita incluir secretos o detalles de la trama que no quieras que los jugadores conozcan de antemano.';

  @override
  String get characterEditStorySummaryDescription =>
      'Presenta brevemente la historia en una frase para comprender rápidamente la situación del personaje.';

  @override
  String get characterEditStorySummaryHint =>
      'Por ejemplo: Una historia de amor que comienza con una relación contractual con un médico frío y distante';

  @override
  String get characterEditInitialStoryDescription =>
      'La situación de la historia que el jugador verá al entrar por primera vez en la sala de chat.';

  @override
  String get characterEditFirstLineDescription =>
      'La primera frase que dice el personaje al conocer al jugador.';

  @override
  String get characterEditCustomStatusBar =>
      'Barra de estado de la historia (opcional)';

  @override
  String get characterEditCustomStatusBarDescription =>
      'Solo se aplica al modo Historia y al modo Inmersivo. Puedes configurar el estado, la ubicación, la vestimenta o la relación del personaje para que aparezcan siempre al final de las respuestas. Si lo dejas vacío, no se generará ninguna barra de estado.';

  @override
  String get characterProfileCharacterIntro => 'Presentación del personaje';

  @override
  String get characterProfileNoIntroduction =>
      'El creador aún no ha añadido una presentación del personaje';

  @override
  String get characterProfileViewMore => 'Ver más';

  @override
  String get characterProfileCollapse => 'Ver menos';

  @override
  String get characterEditSelectedTagOrder =>
      'Arrastra las etiquetas seleccionadas para ajustar el orden en que se muestran';

  @override
  String get mailActivityGiftFallback => 'Regalo del evento';

  @override
  String get mailFilterAll => 'Todo';

  @override
  String get mailFilterCollected => 'Guardadas';

  @override
  String get mailCollectedEmptyTitle => 'Aún no hay cartas guardadas';

  @override
  String get mailCollectedEmptyHint =>
      'Abre la carta que quieras guardar y pulsa el botón de guardar en la esquina superior derecha.';

  @override
  String get mailQixiLimitedBadge => 'Edición limitada de Qixi';

  @override
  String get mailQixiThreeDayPromise =>
      'Qixi de LoveyDovey・Una promesa de tres días';

  @override
  String mailQixiFromCharacter(String characterName) {
    return 'Carta de Qixi de $characterName';
  }

  @override
  String mailFromCharacter(String characterName) {
    return 'De $characterName';
  }

  @override
  String get mailQixiCollectionLabel => 'Colección limitada de Qixi 2026';

  @override
  String get mailShareGenerating => 'Creando la imagen para compartir……';

  @override
  String mailShareQixiMessage(String characterName) {
    return 'He recibido una carta limitada de Qixi escrita por $characterName';
  }

  @override
  String get mailShareDefaultMessage => 'Una carta de «LoveyDovey»';

  @override
  String get mailShareImageFailed =>
      'No se pudo crear la imagen para compartir. Inténtalo de nuevo más tarde';

  @override
  String get mailCollectedSuccess => 'Carta guardada';

  @override
  String get mailCollectedCancelled => 'Se eliminó de las cartas guardadas';

  @override
  String get mailCollectedUpdateFailed =>
      'No se pudo actualizar el estado de guardado. Inténtalo de nuevo más tarde';

  @override
  String get mailRemoveCollectionTooltip => 'Eliminar de guardadas';

  @override
  String get mailAddCollectionTooltip => 'Guardar carta';

  @override
  String get mailShareTooltip => 'Compartir carta';

  @override
  String mailQixiDayNumber(int day) {
    return 'Día $day';
  }

  @override
  String get mailQixiDetailTitle => 'Carta limitada de Qixi';

  @override
  String get mailQixiShareTooltip => 'Compartir carta de Qixi';

  @override
  String get qixiMaxThreeFriends =>
      'En este evento solo puedes seleccionar hasta 3 personajes amigos';

  @override
  String get qixiLoginRequired =>
      'Inicia sesión antes de participar en el evento de Qixi';

  @override
  String get qixiOutsideEventPeriod =>
      'El evento de Qixi no está disponible en este momento';

  @override
  String get qixiSelectAtLeastOne => 'Selecciona al menos un personaje amigo';

  @override
  String get qixiMysteryCharacter => 'Personaje misterioso';

  @override
  String qixiOpeningStory(String characterName) {
    return '(Con la llegada de Qixi, la Vía Láctea que dormía en lo más profundo de la noche despierta silenciosamente. Las luces de las estrellas dispersas comienzan a reunirse lentamente en el horizonte, como si esperaran a dos personas dispuestas a acudir a su cita y escribir sus nombres juntas.)\n\n(Cuenta la leyenda que el Puente de las Urracas solo se ilumina para quienes desean encontrarse de verdad. Cuando tu nombre y el de \"$characterName\" aparecen juntos sobre el río de estrellas, una tenue luz atraviesa la noche y cae sobre esta sala de chat que existe solo para ustedes dos.)\n\n(A partir de este momento, compartirán una \"Promesa de Qixi de Tres Días\". No es necesario que sean días consecutivos ni preparar una gran confesión. Durante el evento, solo tienen que volver aquí en tres días distintos y compartir un saludo, un sentimiento o alguna pequeña cosa que haya ocurrido hoy.)\n\n(Cada encuentro exitoso encenderá una nueva estrella sobre el Puente de las Urracas. Cuando las tres luces estén encendidas, los sentimientos y recuerdos dispersos en sus conversaciones se convertirán, después de que termine el tercer día completado, en una carta limitada de Qixi escrita solo para ti.)\n\n(Ahora, la primera luz de estrella ya ha descendido. Al otro lado del Puente de las Urracas, parece que \"$characterName\" también ha recibido esta promesa.)\n\n——La Promesa de Qixi de Tres Días comienza ahora.';
  }

  @override
  String get qixiRoomOpenedLastMessage =>
      'La Promesa de Qixi de Tres Días ha comenzado';

  @override
  String get qixiCompanionSlotsFull =>
      'Ya has seleccionado todos los acompañantes disponibles para Qixi';

  @override
  String get qixiSingleRoomOpened =>
      'Tu sala de chat exclusiva de Qixi ya está abierta';

  @override
  String qixiMultipleRoomsOpened(int count) {
    return 'Se han abierto $count salas de chat exclusivas de Qixi';
  }

  @override
  String get qixiCreateRoomFailed =>
      'No se pudo crear la sala de chat de Qixi. Inténtalo de nuevo más tarde';

  @override
  String get qixiEventStartsAt => 'El evento comienza el 8/19 a las 00:00';

  @override
  String get qixiEventActiveUntil =>
      'Evento en curso · Finaliza el 8/26 a las 23:59';

  @override
  String get qixiEventEnded => 'Este evento de Qixi ha finalizado';

  @override
  String get qixiEventHeroTitle =>
      'Qixi de Lovey Time · Juntos hacia el Puente de las Urracas';

  @override
  String get qixiCharacterSelected => 'Seleccionado';

  @override
  String get qixiFriendListLoadFailed =>
      'No se pudo cargar la lista de amigos. Inténtalo de nuevo más tarde';

  @override
  String get qixiNoFriendCharacters => 'Todavía no tienes personajes amigos';

  @override
  String get qixiNoFriendCharactersHint =>
      '¡Ve primero a conocer a un personaje que te guste y luego vuelve para cruzar juntos el Puente de las Urracas!';

  @override
  String get qixiLoadingCharacter => 'Cargando datos del personaje……';

  @override
  String get qixiEventPageTitle => 'Evento limitado de Qixi';

  @override
  String get qixiEventRules =>
      'Durante el evento, elige 3 fechas diferentes, envía un mensaje en la sala de chat exclusiva de Qixi y recibe correctamente una respuesta del personaje para encender una de las tres luces estelares. La carta limitada se enviará después de que termine el tercer día completado. Las fechas del evento y el progreso diario se basan en la hora de Taiwán (UTC+8).';

  @override
  String qixiSelectCompanions(int count) {
    return 'Seleccionar acompañantes ($count/3)';
  }

  @override
  String get qixiSelectionLockedHint =>
      'Puedes seleccionar hasta 3 personajes que hayas añadido como amigos. Una vez elegidos, no podrás cambiarlos.';

  @override
  String get qixiConfirmCompanions => 'Confirmar acompañantes';

  @override
  String get encounterDailyQuote1 =>
      'Hoy, quizá te encuentres con una nueva historia.';

  @override
  String get encounterDailyQuote2 => 'Hoy, deja que tu corazón hable primero.';

  @override
  String get encounterDailyQuote3 =>
      'Hoy, quizá alguien esté esperando encontrarte.';

  @override
  String get encounterDailyQuote4 =>
      'Hoy, atrévete a entrar en una nueva historia.';

  @override
  String get encounterDailyQuote5 => '¿Qué clase de emoción encontrarás hoy?';

  @override
  String get encounterDailyQuote6 => 'Hoy, guarda un poco de ilusión para ti.';

  @override
  String get encounterDailyQuote7 =>
      'Hoy, un nuevo encuentro ya está comenzando.';

  @override
  String get encounterDailyQuote8 =>
      'Hoy, quizá el destino te traiga una pequeña sorpresa.';

  @override
  String get encounterDailyQuote9 =>
      'Hoy, deja que un encuentro comience poco a poco.';

  @override
  String get encounterDailyQuote10 =>
      'Hoy, quizá alguien consiga hacerte detener un momento.';

  @override
  String get encounterDailyQuote11 => '¿A quién te gustaría conocer hoy?';

  @override
  String get encounterDailyQuote12 =>
      'Hoy, no dejes pasar ese vínculo que se acerca en silencio.';

  @override
  String get encounterJoinedToday => 'Se unieron hoy a Lovey Time';

  @override
  String get encounterPopularChats => 'Muy populares en los chats últimamente';

  @override
  String get qixiBannerActiveUntil =>
      'Por tiempo limitado · Hasta el 8/26 a las 23:59';

  @override
  String get qixiBannerStartsAt =>
      'Disponible por tiempo limitado desde el 8/19';

  @override
  String get encounterRecentlyArrived => 'Recién llegados a Lovey Time';

  @override
  String get encounterRecentlyArrivedPlain => 'Recién llegados a Lovey Time';

  @override
  String get encounterViewMore => 'Ver más';

  @override
  String get encounterLovePrompt => '¿Qué tipo de romance quieres vivir hoy?';

  @override
  String get encounterNoCharacters => 'Aún no hay personajes';

  @override
  String get encounterAllLoveTags => 'Todas las etiquetas románticas';

  @override
  String get chatQixiLetterSent => 'La carta limitada ha sido enviada';

  @override
  String get chatQixiLetterPendingTonight =>
      'Las tres estrellas ya están encendidas · La carta se enviará después de esta noche';

  @override
  String get chatQixiTodayCompleted => 'La estrella de hoy ya está encendida';

  @override
  String get chatQixiTodayNotCompleted =>
      'El progreso de hoy aún no está completo';

  @override
  String get chatQixiPromiseTitle =>
      'Qixi de Lovey Time · Promesa de Tres Días';

  @override
  String chatQixiStarProgress(int count) {
    return 'Luz estelar $count/3';
  }

  @override
  String get chatQixiProgressRule =>
      'Completa una conversación en tres días diferentes para encender las estrellas. La carta limitada se enviará después de que termine el tercer día. El progreso diario se calcula según la hora de Taiwán (UTC+8).';

  @override
  String chatQixiDayNumber(int day) {
    return 'Día $day';
  }

  @override
  String get chatWebPurchaseUnavailable =>
      'Las compras no están disponibles actualmente en la versión web. Usa la app Lovey Time para comprar Flores o suscribirte.';

  @override
  String get chatAiThinkingTimeout =>
      'Parece estar sumido en sus pensamientos. Inténtalo de nuevo en un momento……';

  @override
  String get chatAiResponseBlocked =>
      'Parece que sus pensamientos se han visto alterados. Intenta decirlo de una forma más suave.';

  @override
  String get chatRecordingStartFailed =>
      'No se pudo iniciar la grabación. Inténtalo de nuevo más tarde.';

  @override
  String get chatRecordingPlaybackFailed =>
      'No se pudo reproducir la grabación. Inténtalo de nuevo más tarde.';

  @override
  String get chatRoomNotReady =>
      'La sala de chat aún no está lista. Inténtalo de nuevo más tarde.';

  @override
  String get chatRegenerateLimitReached =>
      'Ya has usado todas las regeneraciones de hoy';

  @override
  String get chatTypingIndicator => 'Está escribiendo……';

  @override
  String get chatRegenerateCountSyncFailed =>
      'La regeneración se completó, pero no se pudo sincronizar el contador. Actualiza más tarde.';

  @override
  String get chatRoomNotFound =>
      'No se pudo encontrar la sala de chat de este personaje';

  @override
  String get momentsSearchTooltip => 'Buscar en el Muro de Momentos';

  @override
  String get momentsCreatorNotFound =>
      'No se pudo encontrar la información de este creador';

  @override
  String get momentCommentLoadFailed =>
      'No se pudieron cargar los comentarios. Inténtalo de nuevo más tarde';

  @override
  String get momentCollapseReplies => 'Ocultar respuestas';

  @override
  String momentViewOtherReplies(int count) {
    return 'Ver otras $count respuestas';
  }

  @override
  String get momentSwitchCommentIdentity => 'Cambiar identidad del comentario';

  @override
  String get momentSendCommentTooltip => 'Enviar comentario';

  @override
  String get momentShareCharactersLoadFailed =>
      'No se pudieron cargar los personajes del chat. Inténtalo de nuevo más tarde';

  @override
  String get momentReportLoginRequired =>
      'Inicia sesión antes de denunciar esta publicación';

  @override
  String get momentReportSubmitted =>
      'La denuncia ha sido enviada. La revisaremos';

  @override
  String get momentSelectShareCharacter =>
      'Elige un personaje con el que hayas chateado para compartir esta publicación';

  @override
  String get momentTagCharacterUnavailable =>
      'Esta etiqueta no está vinculada al perfil de un personaje';

  @override
  String get momentCharacterNotFound =>
      'No se encontraron los datos del personaje';

  @override
  String get appUpdateTitle => 'Nueva versión disponible';

  @override
  String get appUpdateMessage =>
      'Hay una nueva versión de LoveyDovey disponible. Actualiza ahora para obtener las funciones y correcciones más recientes.';

  @override
  String get appUpdateLater => 'Más tarde';

  @override
  String get appUpdateGo => 'Actualizar ahora';

  @override
  String get appUpdateCurrentVersion => 'Versión actual';

  @override
  String get appUpdateLatestVersion => 'Última versión';

  @override
  String get appUpdateStoreOpenFailed =>
      'No se puede abrir la tienda en este momento. Inténtalo de nuevo más tarde.';

  @override
  String get auth_error_requires_recent_login =>
      'Tu sesión ha caducado. Inicia sesión de nuevo antes de cambiar la contraseña.';

  @override
  String get auth_error_too_many_requests =>
      'Demasiados intentos. Inténtalo de nuevo más tarde.';

  @override
  String get auth_error_network_failed =>
      'La conexión de red no es estable en este momento. Inténtalo de nuevo más tarde.';

  @override
  String get change_password_failed =>
      'No se pudo cambiar la contraseña. Inténtalo de nuevo más tarde.';

  @override
  String get change_password_account_not_found =>
      'No se pudo encontrar la cuenta con la sesión iniciada. Inicia sesión de nuevo e inténtalo otra vez.';

  @override
  String get change_password_not_password_account =>
      'Esta cuenta no utiliza el inicio de sesión con correo electrónico y contraseña, por lo que no puedes cambiar la contraseña aquí.';

  @override
  String get change_password_same_as_current =>
      'La nueva contraseña no puede ser igual a la actual.';

  @override
  String get change_password_success_title => 'Contraseña actualizada';

  @override
  String get change_password_success_message =>
      'La nueva contraseña se ha configurado correctamente. Utilízala la próxima vez que inicies sesión.';

  @override
  String get change_password_title => 'Cambiar contraseña';

  @override
  String get change_password_security_title => 'Seguridad de la cuenta';

  @override
  String get change_password_description =>
      'Introduce primero tu contraseña actual para verificar tu identidad y, después, configura una nueva contraseña de inicio de sesión.';

  @override
  String get change_password_current_label => 'Contraseña actual';

  @override
  String get change_password_current_required =>
      'Introduce tu contraseña actual';

  @override
  String get change_password_new_label => 'Nueva contraseña';

  @override
  String get change_password_new_required => 'Introduce una nueva contraseña';

  @override
  String get change_password_new_min_length =>
      'La nueva contraseña debe tener al menos 6 caracteres';

  @override
  String get change_password_confirm_label => 'Confirmar nueva contraseña';

  @override
  String get change_password_confirm_required =>
      'Vuelve a introducir la nueva contraseña';

  @override
  String get change_password_mismatch => 'Las nuevas contraseñas no coinciden';

  @override
  String get change_password_hint =>
      'La contraseña debe tener al menos 6 caracteres. Después de cambiarla, deberás utilizar la nueva contraseña la próxima vez que inicies sesión en otros dispositivos.';

  @override
  String get character_npc_add => '＋ Añadir personaje secundario';

  @override
  String character_npc_added_count(int count) {
    return 'Personajes secundarios añadidos: $count';
  }

  @override
  String get character_npc_unnamed => 'Personaje secundario sin nombre';

  @override
  String get character_npc_title => 'Configuración de personajes secundarios';

  @override
  String get character_npc_description =>
      'Crea personajes importantes que aparecerán en la historia para enriquecer el mundo del personaje.';

  @override
  String get character_npc_empty_title =>
      'Aún no has añadido personajes secundarios';

  @override
  String get character_npc_empty_description =>
      'Después de añadirlos, podrás consultar, editar y administrar aquí su configuración.';

  @override
  String character_npc_age(String age) {
    return '$age años';
  }

  @override
  String character_npc_relationship_with_main(String relationship) {
    return 'Relación con el personaje principal: $relationship';
  }

  @override
  String get character_management_login_required => 'Inicia sesión primero';

  @override
  String get character_management_character_tab => 'Personajes';

  @override
  String get character_management_creator_tab => 'Creadores';

  @override
  String get character_management_blocked_characters_empty =>
      'Los personajes con los que suspendas el contacto aparecerán aquí.';

  @override
  String get character_management_blocked_creators_load_failed =>
      'No se pudieron cargar los creadores bloqueados';

  @override
  String get character_management_blocked_creators_empty =>
      'Los creadores que bloquees aparecerán aquí.';

  @override
  String get character_management_creator_fallback => 'Creador';

  @override
  String get character_management_blocked_creator_status => 'Creador bloqueado';

  @override
  String get character_management_blocked_creator_description =>
      'Sus personajes públicos y los que añada posteriormente no aparecerán en las recomendaciones.';

  @override
  String get character_management_unblock_creator_title =>
      'Desbloquear creador';

  @override
  String character_management_unblock_creator_confirm(String creatorName) {
    return '¿Seguro que quieres desbloquear a «$creatorName»?\n\nDespués de desbloquearlo, este creador y sus personajes podrían volver a aparecer en las recomendaciones. Los personajes que hayas bloqueado individualmente seguirán bloqueados.';
  }

  @override
  String character_management_unblock_creator_success(String creatorName) {
    return 'Se desbloqueó a «$creatorName»';
  }

  @override
  String get character_management_unblock_creator_failed =>
      'No se pudo desbloquear. Inténtalo de nuevo más tarde';

  @override
  String get character_management_title => 'Gestión de personajes';

  @override
  String get character_management_subtitle =>
      'Administra los personajes con los que has suspendido el contacto';

  @override
  String get character_management_character_fallback => 'Personaje';

  @override
  String get character_management_blocked_character_status =>
      'Contacto suspendido';

  @override
  String get character_management_blocked_character_description =>
      'Se suspenden las conversaciones y notificaciones sin eliminar los datos relacionados.';

  @override
  String character_management_unblock_character_confirm(String charName) {
    return '¿Seguro que quieres desbloquear a «$charName»? Después de desbloquearlo, el contenido relacionado podría volver a aparecer.';
  }

  @override
  String get creator_follow_following_title => 'Creadores que sigo';

  @override
  String get creator_follow_followers_title => 'Jugadores que me siguen';

  @override
  String creator_follow_load_failed(String error) {
    return 'No se pudo cargar: $error';
  }

  @override
  String get creator_follow_empty_following_title =>
      'Aún no sigues a ningún creador';

  @override
  String get creator_follow_empty_followers_title => 'Aún no tienes seguidores';

  @override
  String get creator_follow_empty_following_description =>
      'Sigue a los creadores que te gusten desde el perfil de un personaje o el Taller de creadores.';

  @override
  String get creator_follow_empty_followers_description =>
      'Los jugadores que te sigan aparecerán aquí.';

  @override
  String get creator_follow_unknown_player => 'Jugador desconocido';

  @override
  String creator_follow_player_id(String playerId) {
    return 'ID: $playerId';
  }

  @override
  String get creator_follow_no_player_id => 'ID de jugador aún no configurado';

  @override
  String get creator_follow_following => 'Siguiendo';

  @override
  String get creator_follow_unfollow_title => 'Dejar de seguir';

  @override
  String get creator_follow_unfollow_confirm =>
      '¿Seguro que quieres dejar de seguir a este creador?';

  @override
  String get creator_follow_unfollow => 'Dejar de seguir';

  @override
  String interaction_history_load_failed(String error) {
    return 'No se pudo cargar: $error';
  }

  @override
  String get creator_profile_report_creator => 'Denunciar creador';

  @override
  String get creator_profile_block_creator => 'Bloquear creador';

  @override
  String get creator_profile_report_login_required =>
      'Inicia sesión antes de denunciar a un creador';

  @override
  String get creator_profile_report_self_not_allowed =>
      'No puedes denunciar tu propio perfil de creador';

  @override
  String creator_profile_report_reason_prompt1(String creatorName) {
    return 'Selecciona un motivo para denunciar a «$creatorName»:';
  }

  @override
  String get creator_profile_report_reason_inappropriate =>
      'Contenido inapropiado o que infringe las normas';

  @override
  String get creator_profile_report_reason_harassment =>
      'Acoso, ataques o contenido de odio';

  @override
  String get creator_profile_report_reason_impersonation =>
      'Suplantación de identidad o identidad falsa';

  @override
  String get creator_profile_report_reason_spam =>
      'Contenido no deseado o promoción maliciosa';

  @override
  String get creator_profile_report_success =>
      'Hemos recibido tu denuncia. Gracias por informarnos';

  @override
  String get creator_profile_report_failed =>
      'No se pudo enviar la denuncia. Inténtalo de nuevo más tarde';

  @override
  String get creator_profile_block_login_required =>
      'Inicia sesión antes de bloquear a un creador';

  @override
  String get creator_profile_block_self_not_allowed =>
      'No puedes bloquearte a ti mismo';

  @override
  String creator_profile_block_confirm(String creatorName) {
    return '¿Seguro que quieres bloquear a «$creatorName»?\n\nDespués de bloquearlo, dejarás de ver el perfil público de este creador. Sus personajes públicos actuales también se añadirán a tu lista de bloqueados.';
  }

  @override
  String get creator_profile_block_confirm_button => 'Confirmar bloqueo';

  @override
  String creator_profile_block_success(String creatorName) {
    return 'Se bloqueó a «$creatorName»';
  }

  @override
  String get creator_profile_block_failed =>
      'No se pudo bloquear. Inténtalo de nuevo más tarde';

  @override
  String get creator_scene_edit_title_edit => 'Editar escena';

  @override
  String get creator_scene_edit_title_add => 'Añadir escena';

  @override
  String get creator_scene_edit_heading_edit =>
      'Ajusta el inicio de esta historia';

  @override
  String get creator_scene_edit_heading_add =>
      'Escribe el inicio de una nueva historia';

  @override
  String get creator_scene_edit_scene_title_label => 'Título de la escena';

  @override
  String get creator_scene_edit_scene_title_hint =>
      'Ejemplo: Reencuentro en una noche lluviosa';

  @override
  String get creator_scene_edit_description_label => 'Descripción de la escena';

  @override
  String get creator_scene_edit_description_hint =>
      'Describe cuándo y dónde ocurre la historia, las relaciones y la situación.';

  @override
  String get creator_scene_edit_opening_label => 'Inicio del personaje';

  @override
  String get creator_scene_edit_opening_hint =>
      'Escribe la primera reacción o frase del personaje al entrar en esta historia.';

  @override
  String get creator_scene_edit_opening_note =>
      'El inicio del personaje será el primer acto de esta escena. Las conversaciones posteriores continuarán centrándose en la personalidad original del personaje.';

  @override
  String get creator_scene_edit_save_changes => 'Guardar cambios';

  @override
  String get creator_scene_edit_save_scene => 'Guardar escena';

  @override
  String get creator_scene_edit_error_title_required =>
      'Introduce primero el título de la escena.';

  @override
  String get creator_scene_edit_error_description_required =>
      'Introduce primero la descripción de la escena.';

  @override
  String get creator_scene_edit_error_opening_required =>
      'Introduce primero el inicio del personaje.';

  @override
  String get creator_scene_edit_save_failed =>
      'No se pudo guardar. Inténtalo de nuevo más tarde.';

  @override
  String get creator_scene_delete_title => '¿Eliminar escena?';

  @override
  String get creator_scene_delete_target_fallback => 'esta escena';

  @override
  String creator_scene_delete_confirm(String sceneTitle) {
    return '¿Seguro que quieres eliminar «$sceneTitle»? Esta acción no se puede deshacer.';
  }

  @override
  String get creator_scene_delete_failed =>
      'No se pudo eliminar. Inténtalo de nuevo más tarde.';

  @override
  String get creator_scene_empty_title => 'Aún no hay escenas de creadores';

  @override
  String creator_scene_empty_description(String characterName) {
    return 'Crea historias alternativas para $characterName\npara que los jugadores puedan comenzar desde otra historia.';
  }

  @override
  String get creator_scene_add => 'Añadir escena';

  @override
  String get creator_scene_unnamed => 'Escena sin título';

  @override
  String creator_scene_opening(String opening) {
    return 'Inicio del personaje: $opening';
  }

  @override
  String get creator_scene_edit => 'Editar';

  @override
  String get creator_scene_delete => 'Eliminar';

  @override
  String get creator_scene_title => 'Escenas de creadores';

  @override
  String get creator_scene_character_unavailable =>
      'La información del personaje no está disponible en este momento.';

  @override
  String get creator_scene_load_failed =>
      'No se pudieron cargar las escenas. Inténtalo de nuevo más tarde.';

  @override
  String get creator_scene_heading =>
      'Crea diferentes inicios de historia para el personaje';

  @override
  String get custom_scene_edit_heading_edit =>
      'Ajusta esta historia que es solo tuya';

  @override
  String get custom_scene_edit_heading_add =>
      'Escribe una historia exclusiva para este chat';

  @override
  String get custom_scene_edit_description_hint =>
      'Describe cuándo y dónde ocurre la historia, las relaciones y la situación desde la que quieres comenzar.';

  @override
  String get custom_scene_edit_note =>
      'Las escenas que crees no incluyen un inicio de personaje predeterminado. Al comenzar, el personaje entrará en la historia según la descripción de la escena y su personalidad original.';

  @override
  String get moment_create_no_mentionable_characters =>
      'Actualmente no hay personajes que puedas mencionar.';

  @override
  String get moment_create_mention_my_characters =>
      'Mencionar a mis personajes';

  @override
  String get moment_create_no_matching_characters =>
      'No se encontraron personajes coincidentes';

  @override
  String get moment_create_my_character => 'Mi personaje';

  @override
  String get moment_create_friend_character => 'Personaje de un amigo';

  @override
  String get moment_create_public_visibility_hint =>
      'La publicación aparecerá en el muro de momentos';

  @override
  String get moment_create_private_visibility_hint =>
      'Solo será visible dentro del círculo designado';

  @override
  String get moment_create_add_image => 'Añadir imagen';

  @override
  String get moment_create_mention_character => 'Mencionar personaje';

  @override
  String get moment_edit_content_hint => 'Comparte cómo te sientes...';

  @override
  String get moment_forward_chat_preview => '【Se compartió una publicación】';

  @override
  String get feedback_image_too_large => 'La imagen no puede superar los 10 MB';

  @override
  String get feedback_image_pick_failed =>
      'No se pudo seleccionar la imagen. Inténtalo de nuevo más tarde';

  @override
  String get feedback_category_general => 'Problema general';

  @override
  String get feedback_category_bug => 'Informe de error';

  @override
  String get feedback_category_suggestion => 'Sugerencia de función';

  @override
  String get feedback_category_flower => 'Problema con los puntos Flor';

  @override
  String get feedback_category_payment => 'Problema de recarga o pago';

  @override
  String get feedback_category_ai_reply => 'Problema con la respuesta de la IA';

  @override
  String get feedback_category_character_report => 'Denunciar personaje';

  @override
  String get feedback_category_moment_report => 'Denunciar publicación';

  @override
  String get feedback_screenshot_required_error =>
      'Adjunta una captura de pantalla para este tipo de problema a fin de que podamos comprobarlo';

  @override
  String get feedback_login_required =>
      'Inicia sesión antes de enviar el informe';

  @override
  String get feedback_mail_received_title =>
      '【Caso creado】Hemos recibido tu informe';

  @override
  String feedback_mail_received_body(String caseNumber) {
    return 'Hemos recibido tu informe y lo revisaremos lo antes posible.\n\nNúmero de caso: $caseNumber\n\nSi el equipo de soporte tiene alguna novedad, recibirás una notificación en el buzón de LoveyDovey.';
  }

  @override
  String get feedback_submit_success =>
      'Tu informe se envió correctamente. ¡Gracias por tus comentarios!';

  @override
  String get feedback_submit_failed =>
      'No se pudo enviar. Comprueba tu conexión e inténtalo de nuevo';

  @override
  String get feedback_category_section_title => 'Tipo de problema';

  @override
  String get feedback_reported_content_title => 'Contenido denunciado';

  @override
  String get feedback_screenshot_required_title =>
      'Captura del problema (obligatoria)';

  @override
  String get feedback_image_optional_title => 'Imagen adicional (opcional)';

  @override
  String get feedback_screenshot_required_description =>
      'Adjunta una captura de pantalla del momento en que ocurrió el problema para que el equipo pueda comprobarlo.';

  @override
  String get feedback_image_optional_description =>
      'Si tienes alguna imagen relacionada, también puedes adjuntarla para facilitar la revisión.';

  @override
  String get feedback_footer_message =>
      'Tus comentarios nos ayudarán a seguir mejorando la experiencia de juego. ¡Gracias!';

  @override
  String get feedback_select_image_semantics =>
      'Seleccionar imagen del informe';

  @override
  String get feedback_opening_gallery => 'Abriendo la galería…';

  @override
  String get feedback_select_image_upload =>
      'Pulsa aquí para seleccionar una imagen y subirla';

  @override
  String get feedback_image_requirements =>
      'Compatible con JPG y PNG, máximo 10 MB por imagen';

  @override
  String get feedback_submitting_semantics => 'Enviando';

  @override
  String get feedback_submit_semantics => 'Enviar informe';

  @override
  String get feedback_submit_button => 'Enviar';

  @override
  String get feedback_remove_image => 'Eliminar imagen';

  @override
  String get feedback_selected_image => 'Imagen seleccionada';

  @override
  String get feedback_change_image => 'Cambiar';

  @override
  String get profile_backpack_title => 'Mi mochila y ventajas exclusivas';

  @override
  String get profile_backpack_total_spent => 'Vínculo romántico acumulado';

  @override
  String profile_backpack_total_spent_amount(int amount) {
    return 'NT\$ $amount';
  }

  @override
  String get profile_backpack_physical_gift_status =>
      'Estado de desbloqueo de la caja de regalo física:';

  @override
  String get profile_backpack_vip_gift_title =>
      '【Amor supremo】Caja de regalo VIP física exclusiva';

  @override
  String get profile_backpack_vip_gift_contents =>
      'Incluye: carta manuscrita exclusiva + muñeco representativo del personaje + carta oficial de agradecimiento';

  @override
  String get profile_backpack_edit_shipping_info => 'Modificar datos de envío';

  @override
  String get profile_backpack_unlock_shipping_info =>
      '¡Desbloqueada! Pulsa aquí para ingresar los datos de envío';

  @override
  String get profile_backpack_shipping_registered =>
      'Tu dirección de envío se ha registrado correctamente. ¡Prepararemos tu regalo lo antes posible!';

  @override
  String profile_backpack_amount_remaining(int amount) {
    return '¡Te faltan NT\$ $amount para desbloquear el gran premio físico!';
  }

  @override
  String get profile_backpack_hint =>
      'Consejo: Puedes consultar otras apariencias y marcos de avatar en tu mochila.';

  @override
  String get profile_backpack_close => 'Cerrar';

  @override
  String get profile_physical_gift_title =>
      '【Amor supremo】Desbloqueo de la caja de regalo física';

  @override
  String get profile_physical_gift_description =>
      '¡Gracias por tu extraordinaria dedicación a «LoveyDovey»!\nIntroduce los siguientes datos de envío y te enviaremos una carta manuscrita exclusiva y un muñeco representativo del personaje:';

  @override
  String get profile_physical_gift_recipient_name =>
      'Nombre legal completo del destinatario';

  @override
  String get profile_physical_gift_phone => 'Teléfono de contacto';

  @override
  String get profile_physical_gift_address =>
      'Dirección de envío completa (incluido el código postal)';

  @override
  String get profile_physical_gift_character_name =>
      'Nombre del personaje cuyo muñeco deseas recibir';

  @override
  String get profile_physical_gift_character_hint =>
      'Ejemplo: Introduce el nombre del personaje';

  @override
  String get profile_physical_gift_fill_later => 'Completar más tarde';

  @override
  String get profile_physical_gift_required_error =>
      '¡Completa todos los datos de envío e introduce el nombre del personaje que deseas!';

  @override
  String get profile_physical_gift_submit_success =>
      '¡Tus datos de envío se enviaron correctamente! ¡Espera nuestra sorpresa física!';

  @override
  String get profile_physical_gift_confirm_submit => 'Confirmar envío';

  @override
  String get profile_tooltip_announcement => 'Avisos';

  @override
  String get profile_tooltip_settings => 'Configuración';

  @override
  String get profile_tooltip_backpack => 'Mi mochila';

  @override
  String get profile_backpack_menu_title => 'Mi mochila';

  @override
  String get profile_about_me_title => 'Sobre mí';

  @override
  String get profile_tab_bio_title => 'Presentación';

  @override
  String get profile_check_in_done => 'Registro completado';

  @override
  String get profile_check_in => 'Registrarse';

  @override
  String get profile_check_in_done_subtitle => 'Hoy ya has dejado tu huella';

  @override
  String get profile_check_in_not_done_subtitle =>
      'Aún no te has registrado hoy';

  @override
  String get profile_likes_label => 'Me gusta';

  @override
  String get profile_heartbeat_diary_subtitle =>
      'Guarda tus momentos más emocionantes';

  @override
  String get profile_create_scene => 'Crear escena';

  @override
  String get profile_link_invalid => 'El formato del enlace no es válido';

  @override
  String get profile_link_open_failed => 'No se puede abrir este enlace';

  @override
  String get profile_link_default_name => 'Mi enlace';

  @override
  String get profile_publish_moment_short => 'Escribe este momento';

  @override
  String edit_profile_default_link_name(int index) {
    return 'Mi enlace $index';
  }

  @override
  String get edit_profile_done => 'Listo';

  @override
  String get edit_profile_social_links => 'Redes sociales y enlaces';

  @override
  String get edit_profile_add_link => 'Añadir enlace';

  @override
  String get edit_profile_link_name_hint => 'Nombre del enlace';

  @override
  String get edit_profile_link_url_hint => 'Introduce el enlace';

  @override
  String get theme_name_starlight => 'Morado estelar';

  @override
  String get theme_name_sakura => 'Rosa cerezo';

  @override
  String get theme_name_ocean => 'Azul océano';

  @override
  String get theme_name_sunset => 'Naranja atardecer';

  @override
  String get theme_name_mint => 'Menta bosque';

  @override
  String get theme_name_midnight => 'Modo nocturno';

  @override
  String get theme_name_custom => 'Color personalizado';

  @override
  String get theme_selection_choose_theme => 'Elegir color del tema';

  @override
  String get theme_selection_title => 'Cambiar el ambiente';

  @override
  String get theme_selection_description =>
      'Elige el color que más te guste y haz que LoveyDovey refleje mejor tu estilo.';

  @override
  String get theme_selection_preview => 'Vista previa';

  @override
  String get theme_selection_characters => 'Personajes';

  @override
  String get theme_selection_posts => 'Publicaciones';

  @override
  String theme_selection_previewing(String themeName) {
    return 'Vista previa actual: $themeName';
  }

  @override
  String get theme_selection_apply => 'Aplicar tema';

  @override
  String get theme_selection_restore_default => 'Restaurar predeterminado';

  @override
  String get theme_selection_choose_color => 'Elige tu color exclusivo';

  @override
  String theme_selection_applied(String themeName) {
    return 'Se aplicó «$themeName»';
  }

  @override
  String get welcome_guide_help => 'Guía del juego';

  @override
  String get welcome_guide_start => 'Comenzar el viaje';

  @override
  String get welcome_guide_next => 'Siguiente';

  @override
  String get welcome_guide_welcome_title =>
      'Te damos la bienvenida a «LoveyDovey»';

  @override
  String get welcome_guide_welcome_description =>
      'Aquí, cada encuentro puede convertirse en una historia inolvidable. Esperamos que «LoveyDovey» te acompañe mientras crean hermosos recuerdos juntos.';

  @override
  String get welcome_guide_chat_title => 'Modos de chat';

  @override
  String get welcome_guide_chat_description =>
      '«LoveyDovey» ofrece varios modos de chat, cada uno con una experiencia de interacción diferente.';

  @override
  String get welcome_guide_daily_title => 'Modo cotidiano';

  @override
  String get welcome_guide_daily_description =>
      'Háganse compañía, compartan su día a día y disfruten de conversaciones relajadas.';

  @override
  String get welcome_guide_story_title => 'Modo historia';

  @override
  String get welcome_guide_story_description =>
      'Avanza en la historia del personaje y desbloquea más tramas e interacciones exclusivas.';

  @override
  String get welcome_guide_immersive_title => 'Modo inmersivo';

  @override
  String get welcome_guide_immersive_description =>
      'Disfruta de conversaciones más envolventes y realistas.';

  @override
  String get welcome_guide_chat_more =>
      'Puedes consultar más información sobre los modos de chat en «Ayuda del juego».';

  @override
  String get welcome_guide_encounter_title => 'Encuentros';

  @override
  String get welcome_guide_encounter_description =>
      'Cada personaje tiene una personalidad, una historia y una voz únicas. Cuando encuentres uno que te guste, añádelo como amigo para conversar, interactuar, compartir tu vida y crear recuerdos juntos.';

  @override
  String get welcome_guide_more_title => 'Más contenido';

  @override
  String get welcome_guide_more_description =>
      'También encontrarás colecciones, creadores, una tienda y muchas otras funciones. Visita «Ayuda del juego» para obtener más información.';

  @override
  String preference_selection_max_error(int count) {
    return 'Puedes seleccionar hasta $count preferencias.';
  }

  @override
  String get preference_selection_save_failed =>
      'No se pueden guardar tus preferencias en este momento. Inténtalo de nuevo más tarde.';

  @override
  String get preference_selection_title =>
      '¿A qué tipo de persona te gustaría conocer?';

  @override
  String get preference_selection_description =>
      'Elige entre 3 y 5 tipos que te gusten para que LoveyDovey empiece a conocerte.';

  @override
  String get preference_selection_recommendation_note =>
      'Las recomendaciones se adaptarán gradualmente a tus interacciones para ajustarse mejor a tus gustos.';

  @override
  String get preference_selection_selected => 'Seleccionado';

  @override
  String get preference_selection_start => 'Empezar desde aquí';

  @override
  String get preference_group_personality => 'Personalidad y estilo';

  @override
  String get preference_group_relationship_age => 'Relación・Diferencia de edad';

  @override
  String get preference_group_story => 'Ambientación de la historia';

  @override
  String get preference_tag_gentle => 'Amable';

  @override
  String get preference_tag_cold => 'Distante';

  @override
  String get preference_tag_scheming => 'Astuto';

  @override
  String get preference_tag_tsundere => 'Tsundere';

  @override
  String get preference_tag_loyal => 'Leal';

  @override
  String get preference_tag_yandere => 'Yandere';

  @override
  String get preference_tag_mysterious => 'Misterioso';

  @override
  String get preference_tag_healing => 'Reconfortante';

  @override
  String get preference_tag_gap_moe => 'Personalidad inesperada';

  @override
  String get preference_tag_older => 'Mayor';

  @override
  String get preference_tag_younger => 'Menor';

  @override
  String get preference_tag_ceo => 'CEO dominante';

  @override
  String get preference_tag_school => 'Escolar';

  @override
  String get preference_tag_workplace => 'Laboral';

  @override
  String get preference_tag_ancient => 'Histórico';

  @override
  String get preference_tag_nonhuman => 'No humano';

  @override
  String get encounter_load_failed =>
      'No se pudieron cargar los datos de encuentros. Inténtalo de nuevo más tarde.';

  @override
  String get encounter_no_available_characters =>
      'Aún no hay personajes disponibles para conocer';

  @override
  String get encounter_category_empty =>
      'Actualmente no hay personajes en esta categoría';

  @override
  String get encounter_category_all => 'Todo';

  @override
  String get encounter_category_new_characters => 'Personajes nuevos';

  @override
  String get encounter_category_xianxia => 'Xianxia';

  @override
  String get encounter_category_childhood_friend => 'Amigos de la infancia';

  @override
  String get encounter_category_master_disciple => 'Maestro y discípulo';

  @override
  String get encounter_category_sweet_romance => 'Romance dulce';

  @override
  String get encounter_category_other => 'Otros';

  @override
  String get character_edit_tab_character_settings =>
      'Configuración del personaje';

  @override
  String get character_edit_test => 'Probar';

  @override
  String get character_edit_supporting_basic_info => 'Información básica';

  @override
  String get character_edit_supporting_main_setting =>
      'Relación con el personaje principal';

  @override
  String get character_edit_supporting_main_description =>
      'Describe la relación entre este personaje secundario y el personaje principal, así como su papel en la historia.';

  @override
  String get character_edit_banner_preview_hint =>
      'Pulsa la imagen para verla en tamaño completo';

  @override
  String get character_edit_main_photo_hint =>
      'La primera imagen se utilizará como avatar principal';

  @override
  String get character_edit_other_photos => 'Otras fotos del personaje';

  @override
  String get character_edit_photo_action_hint =>
      'Pulsa una foto para previsualizarla; pulsa el lápiz para editar su configuración';

  @override
  String character_edit_over_limit_warning(String label, String count) {
    return '$label supera el límite de $count caracteres. Corrígelo antes de publicar.';
  }

  @override
  String get memo_notification_channel_name => 'Recordatorios';

  @override
  String get memo_notification_channel_description =>
      'Los personajes recuerdan a los jugadores las notas que han programado';

  @override
  String memo_notification_title(String characterName) {
    return '$characterName te lo recuerda';
  }

  @override
  String memo_notification_tsundere(String memoContent) {
    return 'No es que me preocupe por ti, solo no quiero que se te olvide. Recuerda hoy: $memoContent';
  }

  @override
  String memo_notification_dominant(String memoContent) {
    return 'Ya he anotado tu agenda por ti. Cumple a tiempo. Recuerda hoy: $memoContent';
  }

  @override
  String memo_notification_yandere(String memoContent) {
    return 'No puedes olvidarlo, ¿de acuerdo? Yo lo recordaré siempre. Recuerda hoy: $memoContent';
  }

  @override
  String memo_notification_gentle(String memoContent) {
    return 'Pensé que podrías olvidarlo por estar ocupado, así que quería recordártelo. Recuerda hoy: $memoContent';
  }

  @override
  String memo_notification_cold(String memoContent) {
    return 'Tengo que recordarte algo. Recuerda hoy: $memoContent';
  }

  @override
  String memo_notification_sunny(String memoContent) {
    return '¡Oye, todavía tienes algo importante que hacer hoy! No olvides: $memoContent';
  }

  @override
  String memo_notification_lazy(String memoContent) {
    return 'Aunque preferiría seguir tumbado, tengo que recordártelo. Recuerda hoy: $memoContent';
  }

  @override
  String memo_notification_older(String memoContent) {
    return 'Pórtate bien y no olvides lo que tienes que hacer hoy. Recuerda: $memoContent';
  }

  @override
  String memo_notification_younger(String memoContent) {
    return '¡Me he acordado por ti! No olvides hoy: $memoContent';
  }

  @override
  String memo_notification_mechanical(String memoContent) {
    return 'Recordatorio activado. Tarea de hoy: $memoContent';
  }

  @override
  String memo_notification_default(String memoContent) {
    return 'No olvides hoy: $memoContent';
  }

  @override
  String get recommendation_load_failed =>
      'No se pueden cargar las recomendaciones en este momento. Inténtalo de nuevo más tarde.';

  @override
  String get recommendation_reload => 'Volver a cargar';

  @override
  String get recommendation_empty =>
      'Aún no hay personajes que podamos recomendarte.';

  @override
  String get recommendation_title => 'Encuentros elegidos para ti';

  @override
  String get recommendation_featured_title => 'Empieza por conocerlos';

  @override
  String get recommendation_featured_subtitle =>
      'Primero te mostraremos los encuentros que mejor encajen contigo.';

  @override
  String get recommendation_matched_behavior_title =>
      'Cada vez más acorde con tus gustos';

  @override
  String get recommendation_matched_initial_title =>
      'Según tus preferencias iniciales';

  @override
  String get recommendation_matched_behavior_subtitle =>
      'A partir del cuarto día, tus interacciones recientes también influirán en el orden.';

  @override
  String get recommendation_matched_initial_subtitle =>
      'Por ahora, utilizaremos las etiquetas que seleccionaste al principio para reducir las opciones.';

  @override
  String get recommendation_explore_title => 'Quizás también te gusten';

  @override
  String get recommendation_explore_subtitle =>
      'Conservaremos algunas opciones al azar para que también puedas conocer de vez en cuando a alguien diferente.';

  @override
  String get recommendation_refreshing =>
      'Preparando nuevos encuentros para ti……';

  @override
  String get recommendation_badge_for_you => 'Recomendado para ti';

  @override
  String get recommendation_badge_featured => 'Encuentro destacado';

  @override
  String get recommendation_badge_explore => 'Explorar';

  @override
  String get recommendation_default_occupation_hint =>
      'Échale un vistazo; quizás sea tu próximo flechazo.';

  @override
  String get recommendation_explore_fallback =>
      'Prueba algo diferente; quizás coincida justo con aquello que hace latir tu corazón.';

  @override
  String get recommendation_behavior_hint_similar_type =>
      'Últimamente prestas más atención a personajes de este tipo';

  @override
  String get recommendation_behavior_hint_forming =>
      'Tus preferencias de interacción están tomando forma poco a poco';

  @override
  String get recommendation_behavior_hint_recent =>
      'Seleccionado según tus interacciones recientes';

  @override
  String recommendation_reason_liked_tags(String tags) {
    return 'Porque te gusta・$tags';
  }

  @override
  String get recommendation_reason_popular =>
      'Mucha gente ha visitado este personaje últimamente';

  @override
  String get recommendation_reason_default =>
      'Quizás sea tu próximo encuentro perfecto';

  @override
  String get scene_delete_title => '¿Eliminar escena?';

  @override
  String scene_delete_content(String title) {
    return '¿Seguro que quieres eliminar «$title»? Esta acción no se puede deshacer.';
  }

  @override
  String get scene_unnamed => 'Escena sin título';

  @override
  String get scene_cancel => 'Cancelar';

  @override
  String get scene_delete => 'Eliminar';

  @override
  String get scene_delete_failed =>
      'No se pudo eliminar. Inténtalo de nuevo más tarde.';

  @override
  String get scene_start_failed =>
      'No se puede iniciar la escena en este momento. Inténtalo de nuevo más tarde.';

  @override
  String get scene_end_title => '¿Finalizar escena?';

  @override
  String get scene_end_content =>
      'Después de finalizarla, volverás al chat normal. El historial de la conversación actual no se eliminará.';

  @override
  String get scene_end_action => 'Finalizar escena';

  @override
  String get scene_ended => 'Escena finalizada';

  @override
  String get scene_end_failed =>
      'No se puede finalizar la escena en este momento. Inténtalo de nuevo más tarde.';

  @override
  String get scene_active_label => 'En curso';

  @override
  String scene_opening(String opening) {
    return 'Inicio del personaje: $opening';
  }

  @override
  String get scene_edit => 'Editar';

  @override
  String get scene_start => 'Iniciar escena';

  @override
  String get scene_creator_load_failed =>
      'No se pudieron cargar las escenas del creador.';

  @override
  String get scene_creator_empty_title => 'Aún no hay escenas del creador';

  @override
  String get scene_creator_empty_body =>
      'El creador de este personaje aún no ha creado historias adicionales.';

  @override
  String get scene_custom_load_failed =>
      'No se pudieron cargar las escenas personalizadas.';

  @override
  String get scene_custom_empty_title => 'Aún no has creado ninguna escena';

  @override
  String get scene_custom_empty_body =>
      'Crea una historia exclusiva para este chat.';

  @override
  String get scene_add => 'Añadir escena';

  @override
  String get scene_title => 'Escenas';

  @override
  String get scene_tab_creator => 'Escenas del creador';

  @override
  String get scene_tab_custom => 'Creación propia';

  @override
  String get chat_book_player => 'Jugador';

  @override
  String get chat_book_title => 'Historial de conversaciones';

  @override
  String get chat_book_export_pdf => 'Exportar PDF';

  @override
  String get chat_book_brand => '— LoveyDovey';

  @override
  String get chat_book_change_cover => 'Cambiar portada';

  @override
  String get chat_book_cover_subtitle =>
      'Nuestros momentos juntos · Libro de recuerdos';

  @override
  String get chat_book_choose_cover => 'Elegir portada del libro de recuerdos';

  @override
  String get chat_book_initial_story => 'Historia inicial';

  @override
  String chat_book_transcript_title(String characterName) {
    return '$characterName · Historial de conversaciones';
  }

  @override
  String chat_book_continuation(String name) {
    return '$name · Continuación';
  }

  @override
  String get chat_book_previous_page => 'Página anterior';

  @override
  String get chat_book_next_page => 'Página siguiente';

  @override
  String get chat_book_photo_message => '〔Foto〕';

  @override
  String get chat_book_audio_message => '〔Mensaje de voz〕';

  @override
  String get chat_book_generic_message => '〔Mensaje〕';

  @override
  String chat_book_export_failed(String error) {
    return 'No se pudo exportar el PDF: $error';
  }

  @override
  String email_policy_open_failed(String title) {
    return 'No se pudo abrir $title. Comprueba tu conexión e inténtalo de nuevo.';
  }

  @override
  String email_policy_read_instruction(String title) {
    return 'Abre y lee primero el contenido completo de $title. Cuando termines, vuelve a «LoveyDovey» y pulsa «He leído y acepto».';
  }

  @override
  String get email_policy_opening => 'Abriendo……';

  @override
  String email_policy_read_full(String title) {
    return 'Leer todo el contenido de $title';
  }

  @override
  String email_policy_opened_ready(String title) {
    return 'Has abierto $title. Ya puedes confirmar tu aceptación.';
  }

  @override
  String email_policy_not_opened(String title) {
    return 'Aún no has abierto $title.';
  }

  @override
  String get email_policy_cancel_login => 'Cancelar inicio de sesión';

  @override
  String get email_policy_agree => 'He leído y acepto';

  @override
  String get email_policy_status_check_failed =>
      'No se puede comprobar el estado de aceptación en este momento. Inténtalo de nuevo más tarde.';

  @override
  String get email_policy_login_notice =>
      'Al iniciar sesión por primera vez o cuando se actualicen las condiciones, deberás leer y aceptar los Términos del servicio y la Política de privacidad.';

  @override
  String get email_policy_refresh => 'Actualizar';

  @override
  String get email_policy_page_load_failed => 'No se pudo cargar la página';

  @override
  String get email_policy_check_network =>
      'Comprueba tu conexión e inténtalo de nuevo.';

  @override
  String get email_policy_reload => 'Volver a cargar';

  @override
  String get login_method_info_google_title => 'Inicio rápido con Google';

  @override
  String get login_method_info_apple_title => 'Iniciar sesión con Apple';

  @override
  String get login_method_info_facebook_title => 'Iniciar sesión con Facebook';

  @override
  String get login_method_info_email_title =>
      'Cuenta de LoveyDovey (correo electrónico)';

  @override
  String get login_method_info_email_provider =>
      'Cuenta de LoveyDovey (correo electrónico)';

  @override
  String login_method_info_content(String providerName) {
    return 'Inicia sesión en «LoveyDovey» mediante $providerName.\n\nTen en cuenta lo siguiente:\n\n• $providerName y los demás métodos de inicio de sesión utilizan sistemas de cuentas diferentes.\n\n• Si creas una cuenta mediante $providerName, continúa iniciando sesión de la misma manera.\n\n• Los datos de personajes, el historial de conversaciones y las compras no se comparten entre distintos métodos de inicio de sesión.\n\nTe recomendamos seguir utilizando el mismo método después de iniciar sesión por primera vez para evitar crear cuentas diferentes cuyos datos no puedan compartirse.';
  }

  @override
  String get login_method_info_got_it => 'Entendido';

  @override
  String creator_studio_delete_failed(String error) {
    return 'No se pudo eliminar: $error';
  }

  @override
  String get creator_studio_subtitle =>
      'Guarda tus ideas, organiza tus personajes y completa tus creaciones a tu propio ritmo';

  @override
  String creator_studio_load_failed(String error) {
    return 'No se pudo cargar el estudio: $error';
  }

  @override
  String get creator_studio_add_character => 'Añadir personaje';

  @override
  String get creator_studio_public_title => 'Personajes públicos';

  @override
  String get creator_studio_public_subtitle =>
      'Publicados y visibles para otros jugadores';

  @override
  String get creator_studio_public_empty =>
      'Actualmente no hay personajes públicos';

  @override
  String get creator_studio_private_title => 'Personajes privados';

  @override
  String get creator_studio_private_subtitle => 'Solo tú puedes verlos';

  @override
  String get creator_studio_private_empty =>
      'Actualmente no hay personajes privados';

  @override
  String get creator_studio_draft_title => 'Borradores';

  @override
  String get creator_studio_draft_subtitle => 'Creaciones aún sin terminar';

  @override
  String get creator_studio_draft_empty =>
      'Actualmente no hay borradores sin terminar';

  @override
  String get creator_studio_draft_empty_title => 'Aún no hay borradores';

  @override
  String get creator_studio_draft_empty_hint =>
      'Cuando llegue la inspiración, anótala primero aquí';

  @override
  String get creator_studio_status_public => 'Público';

  @override
  String get creator_studio_status_private => 'Privado';

  @override
  String get creator_studio_status_draft => 'Borrador';

  @override
  String get creator_studio_character_load_failed =>
      'No se pudieron cargar los datos del personaje';

  @override
  String get creator_studio_delete_draft_tooltip => 'Eliminar borrador';

  @override
  String get creator_studio_unnamed_creator => 'Creador sin nombre';

  @override
  String get creator_studio_no_bio => 'Aún no se ha añadido una presentación';

  @override
  String get chat_input_tools => 'Herramientas';

  @override
  String get chat_input_expand_tools => 'Mostrar herramientas';

  @override
  String get chat_input_stop => 'Detener';

  @override
  String get chat_input_send => 'Enviar';

  @override
  String get chat_side_menu_section_chat => 'Chat';

  @override
  String get chat_side_menu_section_relationship => 'Relación';

  @override
  String get chat_side_menu_section_memory => 'Gestión de recuerdos';

  @override
  String get character_navigator_confidential_title => 'Archivo confidencial';

  @override
  String get character_navigator_unavailable_message =>
      'Es posible que este personaje se haya hecho privado, retirado de la plataforma, archivado por infringir las normas o eliminado.';

  @override
  String get character_navigator_got_it => 'Entendido';

  @override
  String get character_navigator_load_failed_title => 'No se pudo cargar';

  @override
  String get character_navigator_load_failed_message =>
      'Los datos del personaje no están disponibles temporalmente. Inténtalo de nuevo más tarde.';

  @override
  String get character_navigator_confirm => 'Aceptar';

  @override
  String get character_profile_add_bookmark => 'Guardar personaje';

  @override
  String get character_profile_remove_bookmark => 'Eliminar de guardados';

  @override
  String get character_profile_pronoun_female => 'Ella';

  @override
  String get character_profile_pronoun_male => 'Él';

  @override
  String get character_profile_pronoun_neutral => 'Elle';

  @override
  String get chat_home_pin_limit_reached =>
      'Puedes fijar hasta 3 chats. Primero debes desfijar otro chat.';

  @override
  String get chat_home_pinned_success => 'Chat fijado';

  @override
  String get chat_home_unpinned_success => 'Chat desfijado';

  @override
  String chat_home_pin_update_failed(String error) {
    return 'No se pudo actualizar el estado de fijación: $error';
  }

  @override
  String get chat_home_unpin => 'Desfijar';

  @override
  String get chat_home_pin => 'Fijar chat';

  @override
  String chat_home_time_label(String time) {
    return 'Hora: $time';
  }

  @override
  String get main_check_in_already_done =>
      'Ya has registrado tu asistencia hoy';

  @override
  String get nav_recommend => 'Recomendados';

  @override
  String get moments_auto_reply_title =>
      'Permitir que la IA responda automáticamente a las publicaciones de los jugadores';

  @override
  String get moments_auto_reply_description =>
      'Al activar esta opción, el sistema podrá elegir a este personaje para responder a las publicaciones de los jugadores.';

  @override
  String get mailOriginalQuestionLabel => 'Tu pregunta original';

  @override
  String get hidden_moments_empty_hint => 'Aún no hay publicaciones ocultas';

  @override
  String get moment_search_unavailable =>
      'La búsqueda no está disponible temporalmente. Inténtalo de nuevo más tarde.';

  @override
  String get moment_search_hint =>
      'Buscar publicaciones públicas, personajes o creadores';

  @override
  String get moment_search_instruction =>
      'Introduce el contenido de una publicación, el nombre de un personaje o el nombre de un creador';

  @override
  String get moment_search_no_results =>
      'No se encontraron publicaciones públicas relacionadas';

  @override
  String get settingsErrorTitle => 'Se produjo un error';

  @override
  String get settingsChangePasswordSubtitle =>
      'Verifica tu contraseña actual y configura una nueva contraseña de inicio de sesión';

  @override
  String get settingsCreatorGuidelines => 'Normas para creadores';

  @override
  String get settingsPlayGuide => 'Guía del juego';

  @override
  String get language_selection_subtitle => 'Elige el idioma que prefieras';

  @override
  String get search_character_hint =>
      'Buscar personajes, creadores, profesiones o etiquetas';

  @override
  String get search_character_clear => 'Borrar';

  @override
  String get search_character_recent => 'Búsquedas recientes';

  @override
  String get search_character_load_failed =>
      'No se pudieron cargar los datos de búsqueda. Inténtalo de nuevo más tarde.';

  @override
  String get search_character_popular => 'Los favoritos del momento';

  @override
  String search_character_result_count(int count) {
    return 'Se encontraron $count personajes';
  }

  @override
  String get shop_tab_monthly => 'Pase mensual';

  @override
  String shop_joined_days(int days) {
    return 'Llevas $days días en LoveyDovey';
  }

  @override
  String get shop_vip_tier_1_title => 'Amor a primera vista';

  @override
  String get shop_vip_tier_1_reward =>
      '20 puntos Flor + título exclusivo para principiantes';

  @override
  String get shop_vip_tier_2_title => 'Latido de luz';

  @override
  String get shop_vip_tier_2_reward =>
      'Marco de avatar exclusivo 【Latido de luz】';

  @override
  String get shop_vip_tier_3_title => 'Susurros bajo las estrellas';

  @override
  String get shop_vip_tier_3_reward =>
      'Burbuja de chat exclusiva + 50 puntos Flor';

  @override
  String get shop_vip_tier_4_title => 'Atardecer romántico';

  @override
  String get shop_vip_tier_4_reward => 'Icono exclusivo de la aplicación';

  @override
  String get shop_vip_tier_5_title => 'Corazón palpitante';

  @override
  String get shop_vip_tier_5_reward =>
      'Efecto al tocar la pantalla (Lottie) + 100 puntos Flor';

  @override
  String get shop_vip_tier_6_title => 'Promesa eterna';

  @override
  String get shop_vip_tier_6_reward =>
      'Marco de avatar animado avanzado + 200 puntos Flor';

  @override
  String get shop_vip_tier_7_title => 'Encuentro de almas';

  @override
  String get shop_vip_tier_7_reward =>
      'Efecto animado de burbuja de chat + título avanzado exclusivo';

  @override
  String get shop_vip_tier_8_title => 'Devoción solo para ti';

  @override
  String get shop_vip_tier_8_reward =>
      'Placa animada prémium + 500 puntos Flor';

  @override
  String get shop_vip_tier_9_title => 'Galaxia resplandeciente';

  @override
  String get shop_vip_tier_9_reward =>
      'Efecto de entrada Lottie exclusivo + atención al cliente exclusiva';

  @override
  String get shop_vip_tier_10_title => 'Amor supremo';

  @override
  String get shop_vip_tier_10_reward =>
      '【Caja de regalo VIP física exclusiva】 (Carta manuscrita + muñeco del personaje)';

  @override
  String get shop_vip_total_bond => 'Vínculo romántico acumulado';

  @override
  String get shop_vip_all_unlocked =>
      '¡Has desbloqueado todos los privilegios prémium!';

  @override
  String shop_vip_next_unlock(int amount) {
    return 'Recarga NT\$ $amount más para desbloquear el siguiente nivel';
  }

  @override
  String get call_connecting => 'Conectando la llamada...';

  @override
  String get call_listening_auto_send =>
      'Escuchando... (Se enviará automáticamente cuando termines de hablar)';

  @override
  String get call_listening_release_to_send =>
      'Escuchando... (Suelta para enviar)';

  @override
  String call_sending_transcript(String text) {
    return ' $text\n\n(Enviando...)';
  }

  @override
  String get help_translation_fallback =>
      'La guía del juego aún no está disponible en este idioma. Por ahora, se mostrará en chino tradicional.';

  @override
  String get help_all_categories => 'Todo';

  @override
  String get help_subtitle_companion =>
      'Funciones cotidianas y herramientas útiles';

  @override
  String get help_subtitle_ai_chat => 'Chat, voz e interacciones inteligentes';

  @override
  String get help_subtitle_creation =>
      'Configuración de personajes y funciones de creación';

  @override
  String get help_subtitle_explore =>
      'Exploración de personajes y contenido del juego';

  @override
  String get help_subtitle_care => 'Compañía afectuosa y atención cotidiana';

  @override
  String get help_subtitle_general =>
      'Funciones habituales e instrucciones de uso';

  @override
  String get chat_interact_fun => 'Actividades divertidas';

  @override
  String get memo_notification_permission_missing =>
      'Las notificaciones no están habilitadas. La nota se guardará, pero no recibirás ningún recordatorio del sistema.';

  @override
  String memo_saved_with_reminder(String characterName) {
    return 'Nota guardada. ¡$characterName te lo recordará!';
  }

  @override
  String get memo_saved_without_notification =>
      'La nota se guardó, pero las notificaciones no están habilitadas.';

  @override
  String memo_updated_with_reminder(String characterName) {
    return 'Nota actualizada. ¡$characterName te lo recordará!';
  }

  @override
  String get memo_updated_without_notification =>
      'La nota se actualizó, pero actualmente no tienes permiso para recibir notificaciones.';

  @override
  String memo_load_error(String error) {
    return 'Se produjo un error al cargar los datos: $error';
  }

  @override
  String get story_summary_content_required =>
      'El contenido de la historia no puede estar vacío';

  @override
  String get story_summary_edit_hint => 'Escribe vuestra historia...';

  @override
  String get profile_section_basic_info => 'Información básica';

  @override
  String get profile_section_about_me => 'Sobre mí';

  @override
  String get dice_duel_you => 'Tú';

  @override
  String get dice_duel_result_saved => '¡Resultado del duelo guardado!';

  @override
  String get dice_duel_rolling => 'Reuniendo energía cósmica...';

  @override
  String get butterfly_loading_connecting => 'Conectando con el tiempo...';

  @override
  String get character_block_login_required =>
      'Inicia sesión antes de bloquear a un personaje';

  @override
  String get character_block_self_forbidden =>
      'No puedes bloquear a un personaje que hayas creado';

  @override
  String get character_block_title => 'Bloquear personaje';

  @override
  String character_block_confirm_message(String characterName) {
    return '¿Seguro que quieres bloquear a «$characterName»?\n\nDespués de bloquearlo, este personaje dejará de aparecer en contenido recomendado, como Encuentros y Momentos.';
  }

  @override
  String get character_block_confirm => 'Confirmar bloqueo';

  @override
  String character_block_success(String characterName) {
    return 'Se bloqueó a «$characterName»';
  }

  @override
  String get character_block_failed =>
      'No se pudo bloquear al personaje. Inténtalo de nuevo más tarde';

  @override
  String get character_unblock_success => 'Se desbloqueó al personaje';

  @override
  String get character_unblock_failed =>
      'No se pudo desbloquear al personaje. Inténtalo de nuevo más tarde';

  @override
  String get character_report_login_required =>
      'Inicia sesión antes de denunciar a un personaje';

  @override
  String get character_report_self_forbidden =>
      'No puedes denunciar a un personaje que hayas creado';

  @override
  String get character_report_submitted => 'Denuncia enviada. La revisaremos';

  @override
  String get character_report_open_failed =>
      'No se pudo abrir la página de denuncia. Inténtalo de nuevo más tarde';

  @override
  String chat_loader_error(String error) {
    return 'Error al cargar: $error';
  }

  @override
  String get announcement_connection_failed =>
      'Error de conexión. Inténtalo de nuevo más tarde';

  @override
  String get announcement_latest => 'Más reciente';

  @override
  String announcement_published_at(String date) {
    return 'Fecha de publicación: $date';
  }

  @override
  String get announcement_operations_team =>
      'Equipo de operaciones de LoveyDovey';

  @override
  String get legal_creator_guidelines => 'Normas para creadores';

  @override
  String get legal_refresh => 'Actualizar';

  @override
  String get legal_page_load_failed => 'No se pudo cargar la página';

  @override
  String get legal_check_connection_retry =>
      'Comprueba tu conexión a internet e inténtalo de nuevo.';

  @override
  String get legal_reload => 'Volver a cargar';

  @override
  String get chat_web_purchase_unavailable =>
      'Las compras no están disponibles actualmente en la versión web. Usa la aplicación LoveyDovey para comprar puntos Flor o una suscripción.';

  @override
  String get chat_dont_show_again => 'No volver a mostrar este aviso';

  @override
  String get chat_menu_save_transcript => 'Guardar historial del chat';

  @override
  String get chat_menu_reply_model => 'Modelo de respuesta';

  @override
  String get chat_reply_model_menu_tip =>
      '¡El modelo de respuesta ha cambiado de lugar! Ahora puedes encontrarlo en el menú de la esquina superior derecha.';

  @override
  String get defaultProfileName => 'Perfil predeterminado';

  @override
  String get creator_social_links_manage => 'Administrar enlaces sociales';

  @override
  String get creator_social_links_title => 'Enlaces personales y sociales';

  @override
  String get creator_social_links_hint =>
      'Añade los enlaces que quieras mostrar públicamente en tu página de creador. Los campos vacíos no se mostrarán.';

  @override
  String get creator_social_links_website => 'Sitio web personal';

  @override
  String get creator_social_links_saved => 'Enlaces sociales guardados';

  @override
  String get creator_social_links_load_failed =>
      'No se pudieron cargar los enlaces sociales. Inténtalo de nuevo más tarde';

  @override
  String get creator_social_links_save_failed =>
      'No se pudieron guardar los enlaces sociales. Inténtalo de nuevo más tarde';

  @override
  String get creator_social_links_open_failed => 'No se pudo abrir este enlace';

  @override
  String get chat_regenerate_bottom_tip =>
      '¡«Regenerar» se ha movido aquí! Úsalo cuando quieras una respuesta diferente.';

  @override
  String get chat_continue_bottom_tip =>
      '¡«Continuar» se ha movido aquí! Úsalo cuando quieras que el personaje siga hablando.';

  @override
  String get languageSelectionSubtitle =>
      'Elige el idioma con el que te sientas más cómodo';

  @override
  String get chatStatusBarTitle => 'Estado';

  @override
  String get chatStatusBarSubtitle =>
      'Elige la información que quieres mostrar en el chat';

  @override
  String get chatStatusMood => 'Ánimo';

  @override
  String get chatStatusOutfit => 'Ropa';

  @override
  String get chatStatusRelationship => 'Relación';

  @override
  String get chatStatusThought => 'Pensamientos';

  @override
  String get chatStatusWeather => 'Clima';

  @override
  String get chatStatusCurrentState => 'Estado actual';

  @override
  String get chatStatusAction => 'Acción';

  @override
  String get chatStatusAffinity => 'Afinidad';

  @override
  String get chatPreferenceTitle => 'Preferencias del chat';

  @override
  String get chatPreferenceSubtitle =>
      'Estos ajustes solo se aplican a este chat y seguirán activos hasta que los edites o borres.';

  @override
  String get chatPreferenceHint =>
      'Por ejemplo:\\nNo me llames cariño\\nResponde más breve\\nNo añadas con frecuencia acciones o expresiones por mí';

  @override
  String get chatPreferenceClear => 'Borrar';

  @override
  String get chatSettingsDone => 'Listo';

  @override
  String get chat_mode_resonance => 'Resonancia';

  @override
  String get chat_mode_gemini_cost =>
      'Las primeras 10 veces al día son gratis, luego 1 punto';

  @override
  String get chat_mode_gemini_desc =>
      'Ideal para conversaciones relajadas y compañía diaria.';

  @override
  String get chat_mode_story_cost => '5 puntos';

  @override
  String get chat_mode_immersive_cost => '7 puntos';

  @override
  String get chat_mode_resonance_cost => '10 puntos';

  @override
  String get chat_mode_resonance_desc =>
      'Desarrolla con más matices las emociones, la tensión de la relación y las reacciones del personaje.';

  @override
  String get chat_mode_gemini_cost_short => '1 flor';

  @override
  String get chat_mode_story_cost_short => '5 flores';

  @override
  String get chat_mode_immersive_cost_short => '7 flores';

  @override
  String get chat_mode_resonance_cost_short => '10 flores';

  @override
  String get notification_channel_chat_description =>
      'Se usa para recibir las respuestas más recientes de los personajes y recordatorios del juego.';

  @override
  String get subscription_star_contract_name =>
      'Lianlian Shiguang · Pacto Estelar';

  @override
  String moment_notification_comment_on_your_post(
      Object commentText, Object senderNickname) {
    return '$senderNickname comentó en tu publicación: “$commentText”';
  }

  @override
  String get moment_notification_new_reply_title =>
      '¡Nueva respuesta en tu publicación! 💬';

  @override
  String get moment_notification_character_popularity_title =>
      '¡La popularidad del personaje está por las nubes! 🔥';

  @override
  String get font_size_small => 'Pequeño';

  @override
  String get font_size_standard => 'Estándar';

  @override
  String get font_size_slightly_large => 'Un poco grande';

  @override
  String get font_size_large => 'Grande';

  @override
  String get font_size_extra_large => 'Extra grande';

  @override
  String get font_selection_title => 'Fuente';

  @override
  String get font_selection_description =>
      'Elige la fuente que te resulte más cómoda para leer historias y chatear.';

  @override
  String get font_size_title => 'Tamaño de fuente';

  @override
  String get font_selection_tagline =>
      'Vuelve a escribir tu historia con él, la persona que te gusta.';

  @override
  String font_selection_applied_message(Object value1) {
    return 'Se aplicó “$value1”';
  }

  @override
  String get font_selection_local_storage_note =>
      'La fuente y el tamaño se aplican de inmediato y se guardan en este dispositivo. Al restaurar la apariencia predeterminada volverán a “Shiguang Serif + Estándar”.';

  @override
  String get inbox_customer_service_report => 'Reporte a atención al cliente';

  @override
  String get inbox_content_text_message_player_title_send =>
      'Título enviado por el jugador';

  @override
  String get inbox_content_text_message_player_content_send =>
      'Contenido enviado por el jugador';

  @override
  String avatar_frame_equipped_message(Object value1) {
    return 'Se equipó “$value1”';
  }

  @override
  String get avatar_frame_unequip_frame_snackbar => 'Marco de avatar retirado';

  @override
  String get avatar_frame_unequip_frame_message_event =>
      'Marco de avatar del evento';

  @override
  String get avatar_frame_message => 'Marco de avatar';

  @override
  String avatar_frame_load_failed(Object value1) {
    return 'No se pudieron cargar los marcos de avatar: $value1';
  }

  @override
  String get avatar_frame_parse_frames_message_select =>
      'Elige el marco de avatar que quieras usar';

  @override
  String get avatar_frame_parse_frames_message_event =>
      'Los marcos de avatar obtenidos en eventos se conservan para siempre y pueden cambiarse o retirarse en cualquier momento.';

  @override
  String get avatar_frame_parse_frames_title => 'No usar marco de avatar';

  @override
  String get avatar_frame_parse_frames_subtitle_avatar =>
      'Mostrar avatar original';

  @override
  String get avatar_frame_parse_frames_message_event_shop_redeem_current =>
      'Todavía no tienes marcos de avatar.\nLos marcos canjeados en la tienda del evento aparecerán aquí.';

  @override
  String get avatar_frame_parse_frames_message_event_variant_b =>
      'Marco de avatar limitado del evento';

  @override
  String get background_settings_message => 'Fondos limitados';

  @override
  String get background_title_exclusive_photo_current =>
      'Aún no hay fotos exclusivas';

  @override
  String get background_subtitle_unlock_character_photo =>
      'Las fotos del personaje que desbloquees más adelante aparecerán aquí.';

  @override
  String get background_title_login =>
      'Inicia sesión para ver los fondos limitados';

  @override
  String get background_subtitle_redeem_chat_event =>
      'Los fondos de chat obtenidos mediante eventos se guardarán aquí.';

  @override
  String get background_title => 'Todavía no has obtenido fondos limitados';

  @override
  String get background_subtitle_event_shop_redeem_chat =>
      'Los fondos de chat canjeados en la tienda del evento aparecerán aquí.';

  @override
  String get background_is_limited_background_type_message_chat_event =>
      'Fondo de chat limitado del evento';

  @override
  String background_is_limited_background_type_message_current_chat(
      Object value1) {
    return '¿Quieres establecer “$value1” como fondo del chat actual?';
  }

  @override
  String character_edit_message_character_settings(Object value1) {
    return '[Personalidad y configuración del personaje]\n$value1';
  }

  @override
  String character_edit_message(Object value1) {
    return '[Tono y estilo de habla]\n$value1';
  }

  @override
  String character_edit_message_variant_b(Object value1) {
    return '[Interacciones sociales y con el entorno]\n$value1';
  }

  @override
  String character_edit_save_to_draft_message_current_character(Object value1) {
    return 'Personaje principal actual: 【$value1】\n';
  }

  @override
  String character_edit_message_back(Object result) {
    return '🚪 Volviendo a la ProfilePage original: $result';
  }

  @override
  String character_edit_save_character_message(Object value1) {
    return '📦 Preparando la migración de $value1 fragmentos de memoria:';
  }

  @override
  String character_edit_message_complete(Object value1) {
    return '✅ Se migraron $value1 fragmentos de memoria';
  }

  @override
  String character_edit_preload_first_voice_sample_message_background_start(
      Object voiceId) {
    return '⏳ Iniciando la precarga en segundo plano de la primera Voice: $voiceId';
  }

  @override
  String get character_edit_preload_first_voice_sample_message_update =>
      '⚠️ Lista de Voice actualizada; se omiten los resultados antiguos de precarga';

  @override
  String
      get character_edit_preload_first_voice_sample_message_background_complete =>
          '✅ Precarga en segundo plano de la primera Voice completada';

  @override
  String get character_edit_preload_first_voice_sample_message_failed =>
      '⚠️ Error al precargar la primera Voice:';

  @override
  String character_edit_preload_first_voice_sample_message(Object value1) {
    return '✅ matchVoiceFromBank devolvió: $value1';
  }

  @override
  String get character_edit_error_voice =>
      'Formato de respuesta del servicio de voz incorrecto';

  @override
  String get character_edit_error_voice_variant_b =>
      'El servicio de voz no devolvió previews';

  @override
  String character_edit_message_success_voice_match(Object value1) {
    return '✅ Se encontraron $value1 voces coincidentes de Voice Bank';
  }

  @override
  String get character_edit_message_failed_match =>
      '========== Error de coincidencia en Voice Bank ==========';

  @override
  String get character_edit_message_error_match =>
      '========== Error desconocido de coincidencia en Voice Bank ==========';

  @override
  String get character_edit_preview_voice_sample_error_preview =>
      'Formato de respuesta del servicio de escucha previa incorrecto';

  @override
  String get character_edit_preview_voice_sample_error_preview_variant_b =>
      'Los datos de audio de escucha previa están vacíos';

  @override
  String get character_edit_preview_voice_sample_error_failed_preview =>
      'Error al analizar el audio de escucha previa';

  @override
  String get character_edit_test_voice_settings_message_failed =>
      '========== Error en testVoiceSettings ==========';

  @override
  String character_edit_confirm_voice_selection_message_selected(
      Object realVoiceId) {
    return '✅ Voice ID real seleccionado: $realVoiceId';
  }

  @override
  String
      get character_edit_confirm_voice_selection_message_save_failed_select =>
          '========== Error al guardar la selección de Voice Bank ==========';

  @override
  String
      get character_edit_confirm_voice_selection_message_failed_voice_selected =>
          '========== Error al seleccionar una voz de Voice Bank ==========';

  @override
  String get character_to_map_message_creator => 'Creador misterioso';

  @override
  String get character_get_character_by_id_message_load_background_story =>
      'Cargando historia de fondo...';

  @override
  String get character_get_character_by_id_message_sync =>
      'Sincronizando historia inicial...';

  @override
  String get character_get_character_by_id_message =>
      'Preparando frase inicial...';

  @override
  String get character_get_character_by_id_message_background =>
      'Cargando fondo...';

  @override
  String get character_get_character_by_id_message_load => 'Cargando mundo...';

  @override
  String get character_get_character_by_id_message_load_settings =>
      'Cargando configuración principal del personaje...';

  @override
  String get character_get_character_by_id_message_variant_b =>
      'Cargando personalidad...';

  @override
  String get character_get_character_by_id_message_appearance =>
      'Cargando descripción de apariencia...';

  @override
  String get character_get_character_by_id_message_variant_c =>
      'Cargando estilo de habla...';

  @override
  String get character_get_character_by_id_message_load_variant_b =>
      'Aún no cargado';

  @override
  String get character_get_character_by_id_message_variant_d => 'Desconocido';

  @override
  String get character_get_character_by_id_message_load_variant_c =>
      'Cargando ejemplos de diálogo...';

  @override
  String get character_get_character_by_id_message_variant_e =>
      'Primer encuentro';

  @override
  String get character_get_character_by_id_message_variant_f => 'Conocidos';

  @override
  String get character_get_character_by_id_message_variant_g => 'Coqueteo';

  @override
  String get chat_input_message_sticker => 'Sticker';

  @override
  String get chat_text =>
      'Has alcanzado el límite de chats casuales gratuitos de hoy';

  @override
  String get chat_message_flowers_today_continue =>
      'Ya usaste los 10 chats casuales gratuitos de hoy.\n\nA partir de ahora, cada chat casual cuesta 1 Flor. ¿Quieres continuar?';

  @override
  String get chat_text_continue => 'Aceptar y continuar';

  @override
  String get chat_empty_message_label_current_sticker =>
      'Actualmente no hay stickers disponibles.';

  @override
  String get chat_empty_message_label_sticker =>
      'Aún no hay stickers usados recientemente';

  @override
  String get chat_empty_message_label_sticker_variant_b =>
      'Aún no hay stickers favoritos';

  @override
  String get chat_empty_message_label_current_sticker_variant_b =>
      'Actualmente no hay stickers disponibles';

  @override
  String get chat_empty_message_sticker => 'Mis stickers';

  @override
  String get chat_empty_message => 'Usados recientemente';

  @override
  String get chat_empty_message_variant_b => 'Favoritos';

  @override
  String get chat_send_sticker_message_current_unavailable_sticker =>
      'Este sticker no está disponible en este momento';

  @override
  String chat_message_theater(Object sceneTitle) {
    return '—— Teatro・$sceneTitle ——';
  }

  @override
  String get chat_handle_regenerate_button_message_character_reply_again =>
      'Se volverá a generar la respuesta anterior del personaje.';

  @override
  String creator_profile_reason_tile_message_report_select_reason(
      Object creatorName) {
    return 'Elige el motivo para denunciar a “$creatorName”:';
  }

  @override
  String get widget_key_message => 'Estado';

  @override
  String get widget_key_message_variant_b => 'Ubicación';

  @override
  String get widget_label_character => 'Aún no hay estado del personaje';

  @override
  String get widget_format_post_time_label_moment_latest =>
      'Última publicación';

  @override
  String get widget_format_post_time_label_update_moment =>
      'Acaba de actualizar una publicación';

  @override
  String widget_format_post_time_label_minutes_ago_update_moment(
      Object value1) {
    return 'Actualizó una publicación hace $value1 minutos';
  }

  @override
  String widget_format_post_time_label_hours_ago_update_moment(Object value1) {
    return 'Actualizó una publicación hace $value1 horas';
  }

  @override
  String get widget_format_post_time_label_update_moment_days =>
      'Actualizó una publicación ayer';

  @override
  String widget_format_post_time_label_update_moment_days_ago(Object value1) {
    return 'Actualizó una publicación hace $value1 días';
  }

  @override
  String widget_format_post_time_label_update_moment_variant_b(
      Object value1, Object value2) {
    return 'Actualizó una publicación el $value1/$value2';
  }

  @override
  String get widget_format_post_time_message_share_photo =>
      'Compartió una foto';

  @override
  String get widget_format_post_time_message_update_moment =>
      'Actualizó una publicación';

  @override
  String get widget_format_post_time_message_current_character_moment =>
      'Aún no hay publicaciones del personaje';

  @override
  String get widget_extract_daily_quote_message => 'Ubicación:';

  @override
  String get widget_format_daily_quote_time_message_today =>
      'Aún no hay una frase para hoy';

  @override
  String get widget_load_period_care_state_message_today =>
      '“Hoy no te esfuerces demasiado. Me quedaré contigo y vamos con calma.”';

  @override
  String widget_load_period_care_state_message_period_days(Object dayCount) {
    return 'Día $dayCount del período';
  }

  @override
  String get widget_load_period_care_state_message_days =>
      '“Estos días intenta descansar un poco antes. No te agotes.”';

  @override
  String get widget_load_period_care_state_message_today_start =>
      'Se espera que empiece hoy';

  @override
  String widget_load_period_care_state_message_days_variant_b(
      Object daysUntil) {
    return 'Se espera en $daysUntil días';
  }

  @override
  String get widget_load_period_care_state_message_today_variant_b =>
      '“Has trabajado mucho. Cuídate bien hoy.”';

  @override
  String get widget_load_period_care_state_message_period_end =>
      'El período acaba de terminar';

  @override
  String get widget_load_period_care_state_message_today_variant_c =>
      '“Recuerda cuidarte bien hoy también.”';

  @override
  String get widget_load_period_care_state_message_current_reminder =>
      'No hay recordatorios especiales del ciclo en este momento';

  @override
  String get widget_load_period_care_state_message =>
      'Aún no hay suficientes registros del ciclo';

  @override
  String get widget_parse_character_birthday_message => 'Año';

  @override
  String get widget_parse_character_birthday_message_variant_b => 'Mes';

  @override
  String get widget_build_birthday_countdown_lines_message_character_birthday =>
      'Cumpleaños del personaje';

  @override
  String get widget_build_birthday_countdown_lines_message_birthday_settings =>
      'Cumpleaños no configurado';

  @override
  String widget_build_birthday_countdown_lines_message_birthday_countdown(
      Object birthdayLabel) {
    return 'Hasta su cumpleaños・$birthdayLabel';
  }

  @override
  String get widget_build_birthday_countdown_lines_message_today => 'Es hoy';

  @override
  String widget_build_birthday_countdown_lines_message_days(Object days) {
    return 'Faltan $days días';
  }

  @override
  String get widget_build_birthday_countdown_lines_message =>
      'Desde que lo conociste';

  @override
  String get widget_build_birthday_countdown_lines_message_variant_b =>
      'Aún no hay registro del encuentro';

  @override
  String widget_build_birthday_countdown_lines_message_days_variant_b(
      Object value1) {
    return '$value1 días';
  }

  @override
  String get widget_build_birthday_countdown_lines_message_variant_c =>
      'Día importante';

  @override
  String get widget_build_birthday_countdown_lines_message_date_select =>
      'No se seleccionó una fecha';

  @override
  String widget_build_birthday_countdown_lines_message_elapsed_days(
      Object value1) {
    return 'Han pasado $value1 días';
  }

  @override
  String get widget_settings_remove_title_character_latest =>
      'Última publicación del personaje';

  @override
  String get widget_settings_remove_subtitle_moment_latest =>
      'Mira su última actualización sin abrir la app.';

  @override
  String get widget_settings_remove_title_period =>
      'Acompañamiento durante el período';

  @override
  String get widget_settings_remove_subtitle_character_end =>
      'Un poco más de cuidado de tu personaje antes, durante y después del período.';

  @override
  String get widget_settings_remove_title => 'Frase de hoy';

  @override
  String get widget_settings_remove_subtitle_days =>
      'Cada día habrá una frase esperándote en la pantalla de inicio.';

  @override
  String get widget_settings_remove_title_reminder =>
      'Aniversarios / Recordatorios';

  @override
  String get widget_settings_remove_subtitle_character_birthday_reminder =>
      'Recuerda juntos el día en que se conocieron y los cumpleaños, y deja que el personaje te recuerde las cosas importantes.';

  @override
  String get widget_settings_remove_title_character => 'Estado del personaje';

  @override
  String get widget_settings_remove_subtitle_chat_latest_mood =>
      'Lleva a la pantalla de inicio el estado de ánimo, el estado y la ubicación más recientes del chat.';

  @override
  String get widget_settings_size_label => 'Mediano';

  @override
  String get widget_settings_size_label_message_send =>
      'Se envió la solicitud para añadirlo a la pantalla de inicio.';

  @override
  String get widget_settings_size_label_message_try_again_later_failed =>
      'No se pudo añadir a la pantalla de inicio. Inténtalo de nuevo más tarde.';

  @override
  String get widget_settings_edit_saved_widget_message_character_reminder_again =>
      'El antiguo “Recordatorio de tareas del personaje” se integró en “Aniversarios / Recordatorios”. Créalo de nuevo.';

  @override
  String get widget_settings_delete_saved_widget_title_delete_small =>
      '¿Eliminar widget?';

  @override
  String
      widget_settings_delete_saved_widget_message_stop_display_long_press_home_after_delete(
          Object value1, Object value2) {
    return '¿Quieres eliminar “$value1・$value2”?\n\nDespués de eliminarlo, este widget dejará de mostrar contenido del personaje y se indicará al jugador que mantenga pulsada la pantalla de inicio para quitarlo.';
  }

  @override
  String get widget_settings_delete_saved_widget_message_delete_settings_small =>
      'Se eliminó la configuración del widget; el widget correspondiente de la pantalla de inicio quedó desactivado.';

  @override
  String get widget_settings_message_desktop_widget =>
      'Widgets de la pantalla de inicio';

  @override
  String get widget_settings_message_character_days =>
      'Deja que tu personaje favorito te acompañe cada día.';

  @override
  String get widget_settings_message_small => 'Mis widgets';

  @override
  String get widget_settings_message_desktop_widget_variant_b =>
      'Aún no hay widgets en la pantalla de inicio';

  @override
  String get widget_settings_message_character_reminder =>
      'Elige un personaje favorito y muestra sus recordatorios, publicaciones o estado en la pantalla de inicio.';

  @override
  String widget_settings_message_size(Object value1) {
    return 'Tamaño $value1';
  }

  @override
  String get widget_settings_tooltip => 'Añadir a la pantalla de inicio';

  @override
  String get widget_settings_tooltip_small => 'Editar widget';

  @override
  String get widget_settings_tooltip_delete_small => 'Eliminar widget';

  @override
  String get widget_settings_message_desktop_widget_variant_c =>
      'Añadir widget a la pantalla de inicio';

  @override
  String get widget_settings_message_character_photo_content_select_small =>
      'Cada widget puede elegir de forma independiente el personaje, la foto del personaje y el contenido que muestra. También puedes colocar varios personajes a la vez en la pantalla de inicio.';

  @override
  String get widget_settings_desktop_type_selection_message_select_small =>
      'Elegir widget';

  @override
  String get widget_settings_desktop_type_selection_message_select =>
      'Primero elige cómo quieres que tu personaje te acompañe en la pantalla de inicio.';

  @override
  String get widget_settings_go_to_photo_step_message_try_again_later_failed_load_character_photo =>
      'No se pudieron cargar las fotos del personaje. Inténtalo de nuevo más tarde.';

  @override
  String get widget_settings_message_character_select => 'Elegir personaje';

  @override
  String get widget_settings_message_character_friend_days =>
      'Solo se muestran los personajes que has añadido como amigos o con los que ya has chateado.';

  @override
  String get widget_settings_hint_character_search => 'Buscar personajes';

  @override
  String get widget_settings_message_try_again_later_failed_load_character =>
      'No se pudieron cargar los personajes. Inténtalo de nuevo más tarde.';

  @override
  String get widget_settings_message_current_character_chat_friend_add =>
      'No hay personajes que coincidan por ahora. Chatea primero con un personaje o añádelo como amigo.';

  @override
  String get widget_settings_message_character_photo_select =>
      'Siguiente・Elegir foto del personaje';

  @override
  String
      get widget_settings_desktop_photo_selection_message_character_photo_select =>
          'Elegir foto del personaje';

  @override
  String
      widget_settings_desktop_photo_selection_message_current_affection_unlocked_photo(
          Object value1) {
    return 'Afinidad actual $value1・Las fotos desbloqueadas pueden usarse directamente.';
  }

  @override
  String
      get widget_settings_desktop_photo_selection_message_current_character_photo =>
          'Este personaje no tiene fotos disponibles actualmente.';

  @override
  String
      widget_settings_desktop_photo_selection_message_required_affection_unlock_photo(
          Object value1) {
    return 'Se necesita afinidad $value1 para desbloquear esta foto.';
  }

  @override
  String get widget_settings_message_photo_public => 'Foto pública';

  @override
  String widget_settings_message_unlock(Object value1) {
    return 'Se desbloquea con afinidad $value1';
  }

  @override
  String widget_settings_message_unlocked(Object value1) {
    return 'Desbloqueada・Afinidad $value1';
  }

  @override
  String get widget_settings_message_content_settings =>
      'Siguiente・Configurar contenido mostrado';

  @override
  String get widget_settings_open_preview_message_player_select =>
      'Primero selecciona un evento / tarea creado por un jugador.';

  @override
  String get widget_settings_pick_custom_memo_event_message_login_account =>
      'Inicia sesión primero.';

  @override
  String
      get widget_settings_pick_custom_memo_event_message_memo_current_character =>
          'Este personaje aún no tiene eventos / notas.';

  @override
  String get widget_settings_pick_custom_memo_event_message_player_select =>
      'Seleccionar un evento creado por un jugador';

  @override
  String get widget_settings_message_try_again_later_failed_load =>
      'No se pudieron cargar los eventos. Inténtalo de nuevo más tarde.';

  @override
  String get widget_settings_message_content_settings_variant_b =>
      'Configurar contenido mostrado';

  @override
  String get widget_settings_subtitle_content =>
      'Ajusta lo que quieres ver en la pantalla de inicio.';

  @override
  String get widget_settings_message_small_variant_b =>
      'Siguiente・Vista previa del widget';

  @override
  String get widget_settings_title => 'Visualización de publicaciones';

  @override
  String get widget_settings_title_variant_b =>
      'Mostrar imagen de la publicación';

  @override
  String get widget_settings_title_variant_c => 'Mostrar cantidad de Me gusta';

  @override
  String get widget_settings_title_comment => 'Mostrar cantidad de comentarios';

  @override
  String get widget_settings_title_variant_d => 'Privacidad y compañía';

  @override
  String get widget_settings_title_variant_e => 'Modo de privacidad';

  @override
  String get widget_settings_subtitle_period_character =>
      'En la pantalla de inicio solo se muestra el cuidado del personaje, sin mostrar directamente información sobre el período.';

  @override
  String get widget_settings_title_variant_f => 'Modo detallado';

  @override
  String get widget_settings_subtitle_end =>
      'Puede mostrar estados del ciclo como próximo, en curso o recién terminado.';

  @override
  String get widget_settings_title_variant_g => 'Mostrar estado del ciclo';

  @override
  String get widget_settings_title_time => 'Mostrar hora';

  @override
  String get widget_settings_title_update => 'Método de actualización';

  @override
  String get widget_settings_message_update_days => 'Actualizar una vez al día';

  @override
  String get widget_settings_message_update =>
      'Actualizar cada vez que se abre la app';

  @override
  String get widget_settings_text_update =>
      'Actualizar después de abrir la app';

  @override
  String get widget_settings_title_content => 'Contenido de aniversario';

  @override
  String get widget_settings_title_days => 'Días desde que se conocieron';

  @override
  String get widget_settings_subtitle_character_today_days =>
      'Muestra cuántos días han pasado desde que tú y el personaje se conocieron hasta hoy.';

  @override
  String get widget_settings_subtitle_character_birthday =>
      'Muestra cuánto falta para el cumpleaños del personaje.';

  @override
  String get widget_settings_title_player =>
      'Evento / tarea creado por el jugador';

  @override
  String get widget_settings_message_memo_character_select_reminder =>
      'Elige un evento o tarea entre las notas / recordatorios de este personaje.';

  @override
  String widget_settings_message_selected(Object _selectedMemoContent) {
    return 'Seleccionado: $_selectedMemoContent';
  }

  @override
  String get widget_settings_message_select => 'Selecciona hasta 3 elementos';

  @override
  String get widget_settings_message_character =>
      'El estado del personaje puede mostrar hasta 3 elementos.';

  @override
  String get widget_settings_message_small_variant_c =>
      'Vista previa del widget';

  @override
  String get widget_settings_title_confirm => 'Confirmación final';

  @override
  String get widget_settings_subtitle_large =>
      'Mira primero aproximadamente cómo se verá en la pantalla de inicio.';

  @override
  String get widget_settings_title_size => 'Tamaño';

  @override
  String get widget_settings_title_variant_h => 'Diseño';

  @override
  String get widget_settings_label_photo => 'Foto a pantalla completa';

  @override
  String get widget_settings_label_character => 'Tarjeta de personaje';

  @override
  String get widget_settings_message_sync => 'Sincronizando…';

  @override
  String get widget_settings_message_desktop_widget_add =>
      'Añadir widget a la pantalla de inicio';

  @override
  String get widget_settings_sample_lines_message_today_end =>
      '“Hoy terminé un poco antes de lo esperado.”';

  @override
  String get widget_settings_sample_lines_message_days =>
      '“Estos días no te esfuerces demasiado.”';

  @override
  String get widget_settings_sample_lines_message_period => 'Período en curso';

  @override
  String get widget_settings_sample_lines_message_today =>
      '“Descansa un poco más hoy.”';

  @override
  String get widget_settings_sample_lines_message_today_variant_b =>
      '“Hoy tampoco olvides comer bien.”';

  @override
  String get widget_settings_sample_lines_label_birthday_countdown =>
      'Hasta su cumpleaños';

  @override
  String get widget_settings_sample_lines_label_days => 'Faltan 12 días';

  @override
  String get widget_settings_sample_lines_label_days_variant_b => '128 días';

  @override
  String get widget_settings_sample_lines_message_mood =>
      'Ánimo｜Un poco cansado';

  @override
  String get widget_settings_sample_lines_message_end =>
      'Estado｜Acaba de terminar de trabajar';

  @override
  String get widget_settings_sample_lines_message =>
      'Ubicación｜Abajo de la oficina';

  @override
  String get widget_settings_sample_lines_message_variant_b =>
      'Relación｜Pareja';

  @override
  String get widget_settings_sample_lines_message_variant_c =>
      'Ropa｜Suéter de punto gris claro';

  @override
  String get widget_settings_sample_lines_message_days_variant_b =>
      'Clima｜Algo fresco';

  @override
  String get widget_settings_sample_lines_message_variant_d =>
      'Pensamiento｜Quiero verte antes';

  @override
  String get widget_settings_sample_lines_message_variant_e =>
      'Acción｜Ordenando el escritorio';

  @override
  String get widget_settings_sample_lines_message_affection =>
      'Afinidad｜Tranquila y cercana';

  @override
  String get edit_profile_message => 'Decoración del perfil';

  @override
  String get edit_profile_message_current => 'Actualmente no se usa';

  @override
  String
      get event_memory_character_load_characters_message_login_character_select =>
          'Inicia sesión antes de elegir un personaje';

  @override
  String get event_memory_character_center_message_memory_select =>
      'Elige con quién quieres guardar este recuerdo';

  @override
  String get event_memory_character_center_message_character_friend_add =>
      'Aquí solo aparecerán los personajes que creaste tú y los personajes que añadiste como amigos.';

  @override
  String get event_memory_character_center_message_current_character_select =>
      'Actualmente no hay personajes disponibles para elegir';

  @override
  String get event_memory_character_center_message_public_character_character_friend_add =>
      'Crea tu propio personaje o añade primero como amigo a un personaje público que te guste.';

  @override
  String get event_memory_character_message_character_select =>
      'Selecciona primero un personaje';

  @override
  String event_memory_character_message_continue(Object value1) {
    return 'Continuar con $value1';
  }

  @override
  String get event_memory_character_card_message_private => 'Mío・Privado';

  @override
  String get event_memory_character_error_label_load_again => 'Volver a cargar';

  @override
  String
      get event_memory_collection_show_collection_intro_if_needed_message_collection =>
          'Colección Shiguang';

  @override
  String get event_memory_collection_show_collection_intro_if_needed_message_collection_content =>
      'Esta es tu lista de colección, donde puedes ver todo lo que has guardado.';

  @override
  String get event_memory_collection_text_collection_login =>
      'Inicia sesión para ver tu colección';

  @override
  String get event_memory_collection_message_memory => 'Recuerdos';

  @override
  String get event_memory_collection_message_chat_background =>
      'Fondos de chat';

  @override
  String get event_memory_collection_message_avatar_frame_collection =>
      'Aún no has coleccionado marcos de avatar';

  @override
  String get event_memory_collection_message_avatar_frame =>
      'Los marcos de avatar limitados que obtengas más adelante aparecerán aquí.';

  @override
  String get event_memory_collection_message_collection_sticker =>
      'Aún no has coleccionado stickers';

  @override
  String get event_memory_collection_message_sticker =>
      'Los stickers que colecciones más adelante se guardarán aquí.';

  @override
  String get event_memory_collection_message_collection_chat_background =>
      'Aún no has coleccionado fondos de chat';

  @override
  String get event_memory_collection_message_chat_background_variant_b =>
      'Los fondos de chat limitados que obtengas más adelante aparecerán aquí.';

  @override
  String get event_memory_collection_tab_title_collection_temporary =>
      'No se puede cargar la colección temporalmente';

  @override
  String get event_memory_collection_tab_title_collection_memory =>
      'Aún no has coleccionado recuerdos';

  @override
  String get event_memory_collection_tab_subtitle_limited_memory_complete =>
      'Después de completar un recuerdo limitado, puedes guardar aquí tus momentos favoritos.';

  @override
  String get event_memory_collection_item_card_label => 'Objeto limitado';

  @override
  String get event_memory_collection_confirm_delete_owned_item_message_delete =>
      '¿Eliminar objeto limitado?';

  @override
  String
      event_memory_collection_confirm_delete_owned_item_message_after_delete_unavailable(
          Object _itemTypeLabel) {
    return 'Después de eliminarlo, ya no podrás usar este $_itemTypeLabel,';
  }

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_collection =>
          'y dejará de aparecer en “Colección Shiguang”.\n\n';

  @override
  String get event_memory_collection_confirm_delete_owned_item_message_unavailable =>
      'Esto significa que renunciarás al objeto limitado obtenido esta vez y esta acción no se puede deshacer.\n\n';

  @override
  String
      event_memory_collection_confirm_delete_owned_item_message_delete_variant_b(
          Object value1) {
    return '¿Seguro que quieres eliminar “$value1”?';
  }

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_delete_variant_c =>
          'Objeto limitado eliminado';

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_not_found_delete =>
          'No se encontró este objeto limitado; puede que ya haya sido eliminado';

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_collection_current_delete =>
          'Esta colección no se puede eliminar en este momento';

  @override
  String get event_memory_collection_show_preview_message =>
      'Preparando imagen';

  @override
  String get event_memory_collection_show_preview_message_failed_load =>
      'No se pudo cargar la imagen';

  @override
  String get event_memory_collection_save_to_gallery_message_save_current =>
      'La versión web actualmente no permite guardar directamente en la galería del teléfono';

  @override
  String get event_memory_collection_save_to_gallery_message_save_memory =>
      'Se necesita permiso para acceder a la galería y guardar este recuerdo';

  @override
  String get event_memory_collection_save_to_gallery_message_memory =>
      'La imagen del recuerdo aún no está lista. Inténtalo de nuevo.';

  @override
  String get event_memory_collection_save_to_gallery_message_failed_memory =>
      'No se pudo generar la imagen del recuerdo';

  @override
  String get event_memory_collection_save_to_gallery_message_save =>
      'Guardado en la galería del teléfono ♡';

  @override
  String get event_memory_collection_save_to_gallery_message_save_confirm_failed =>
      'Error al guardar. Comprueba el permiso de la galería e inténtalo de nuevo.';

  @override
  String
      get event_memory_collection_delete_collection_title_collection_cancel =>
          '¿Quitar de la colección?';

  @override
  String get event_memory_collection_delete_collection_message_collection_cancel_memory =>
      'Al quitarlo de la colección, este recuerdo dejará de aparecer en “Colección Shiguang”.\n\n¿Seguro que quieres quitarlo?';

  @override
  String
      get event_memory_collection_delete_collection_message_try_again_later_collection_cancel_failed =>
          'No se pudo quitar de la colección. Inténtalo de nuevo más tarde.';

  @override
  String get event_memory_collection_message_collection_memory =>
      'Colección de recuerdos';

  @override
  String get event_memory_collection_label_play => 'Reproducir de nuevo';

  @override
  String get event_memory_collection_label_save => 'Guardando…';

  @override
  String get event_memory_collection_label_save_variant_b =>
      'Guardar en la galería';

  @override
  String get event_memory_collection_collected_card_message_limited_memory =>
      'Lianlian Shiguang・Recuerdo limitado';

  @override
  String get event_memory_collection_create_state_message_end_story =>
      'Hay momentos que\nno desaparecen aunque la historia termine.';

  @override
  String get event_memory_collection_text_collection =>
      'Este recuerdo guardado no tiene ninguna Scene que se pueda volver a reproducir';

  @override
  String get event_memory_collection_message => 'Omitir';

  @override
  String get event_memory_collection_message_end => 'Toca para terminar';

  @override
  String get event_memory_collection_message_continue => 'Toca para continuar';

  @override
  String get event_memory_collection_message_variant_b =>
      'Toca para mostrar el texto completo';

  @override
  String get event_memory_collection_collected_label_collection =>
      'Recién guardado';

  @override
  String get event_memory_collection_collected_item_label_collection_date =>
      'Fecha de colección no registrada';

  @override
  String event_memory_collection_collected_item_label_collection(
      Object day, Object month, Object value1) {
    return 'Guardado el $value1/$month/$day';
  }

  @override
  String get event_memory_text_not_found_event =>
      'No se encontraron los datos del evento';

  @override
  String get event_memory_message_limited_memory_failed_load =>
      'No se pudieron cargar los recuerdos limitados';

  @override
  String get event_memory_as_map_label_unlocked => 'Desbloqueado';

  @override
  String event_memory_as_map_label_unlock(Object currencyIcon,
      Object currencyName, Object currentValue, Object requiredValue) {
    return 'Acumula $currencyIcon $requiredValue $currencyName para desbloquear ($currentValue / $requiredValue)';
  }

  @override
  String get event_memory_as_map_label_unlock_task_event_complete =>
      'Se desbloquea al completar la tarea del evento indicada';

  @override
  String get event_memory_as_map_label_redeem_unlock_event =>
      'Se desbloquea al canjear el objeto del evento indicado';

  @override
  String get event_memory_as_map_label_unlock_variant_b =>
      'Aún no desbloqueado';

  @override
  String get event_memory_hero_message =>
      'Guarda en esta temporada un momento que solo les pertenezca a ustedes dos.';

  @override
  String event_memory_hero_message_limited_memory(
      Object totalCount, Object unlockedCount) {
    return 'Recuerdos limitados  $unlockedCount / $totalCount';
  }

  @override
  String get event_memory_status_label_unlocked => 'Desbloqueado・Sin ver';

  @override
  String get event_memory_status_label => 'Visto';

  @override
  String get event_memory_status_label_collection => 'Coleccionado';

  @override
  String get event_memory_footer_label_memory_start =>
      'Puedes empezar este recuerdo';

  @override
  String get event_memory_footer_label => 'Puedes volver a verlo';

  @override
  String get event_memory_footer_label_collection =>
      'Guardado en Colección Shiguang';

  @override
  String get event_memory_empty_message_limited_memory_event_public =>
      'Este evento aún no tiene recuerdos limitados publicados';

  @override
  String get event_memory_performance_finish_message_memory =>
      'Este recuerdo quedó guardado.';

  @override
  String get event_memory_performance_finish_message_save_collection =>
      'Las colecciones permanecen dentro del juego. Solo se solicitará permiso de la galería al guardar en el teléfono.';

  @override
  String get event_memory_performance_finish_message => 'Procesando…';

  @override
  String get event_memory_performance_finish_message_collection_memory =>
      'Guardar este recuerdo';

  @override
  String get event_memory_performance_confirm_uncollect_memory_message_collection_cancel_memory_again_remove =>
      'Al quitarlo, este recuerdo se eliminará de “Colección Shiguang”. Podrás volver a verlo y guardarlo otra vez más adelante.';

  @override
  String
      get event_memory_performance_uncollect_memory_message_collection_login =>
          'Inicia sesión antes de administrar las colecciones';

  @override
  String
      get event_memory_performance_collect_memory_message_collection_login_memory =>
          'Inicia sesión antes de guardar este recuerdo';

  @override
  String
      get event_memory_performance_collect_memory_message_collection_memory =>
          'Recuerdo guardado ♡';

  @override
  String
      get event_memory_performance_collect_memory_message_try_again_later_collection_failed =>
          'No se pudo guardar. Inténtalo de nuevo más tarde.';

  @override
  String get event_memory_performance_text_panel_message_complete =>
      'Toca para finalizar';

  @override
  String get event_memory_performance_build_performance_message => 'Omitir';

  @override
  String get event_memory_performance_text_play =>
      'No hay ninguna Scene disponible para reproducir';

  @override
  String get event_memory_profile_change_profile_message_profile =>
      'Cambiar perfil Shiguang';

  @override
  String get event_memory_profile_message_profile_confirm =>
      'Confirmar perfil Shiguang';

  @override
  String get event_memory_profile_center_text_profile_not_found =>
      'No se encontró ningún perfil Shiguang disponible';

  @override
  String get event_memory_profile_center_message_memory =>
      '¿Quién serás en este recuerdo?';

  @override
  String get event_memory_profile_center_message_profile_character_start =>
      'Se seleccionó primero el perfil Shiguang que usaste más recientemente con este personaje. Puedes cambiarlo antes de empezar.';

  @override
  String event_memory_profile_center_message(Object value1) {
    return 'Como “$value1” con';
  }

  @override
  String event_memory_profile_center_message_memory_variant_b(Object value1) {
    return '“$value1” en este recuerdo';
  }

  @override
  String get event_memory_profile_center_label_memory_start =>
      'Empezar recuerdo';

  @override
  String get event_message_failed_load =>
      'No se pudieron cargar los datos del evento';

  @override
  String get event_message_not_found => 'Evento no encontrado';

  @override
  String get event_remaining_label => 'Evento en curso';

  @override
  String event_remaining_label_days(Object value1) {
    return 'Quedan $value1 días';
  }

  @override
  String event_remaining_label_hours(Object value1) {
    return 'Quedan $value1 horas';
  }

  @override
  String get event_remaining_label_end => 'Termina pronto';

  @override
  String get event_balance_pill_tooltip_back => 'Volver';

  @override
  String event_claim_task_message_claim_current(
      Object currency, Object reward, Object value1, Object value2) {
    return 'Recibiste $value1 $reward $value2. Ahora tienes $currency';
  }

  @override
  String get event_claim_task_message_reward_claim => 'Recompensa recibida';

  @override
  String get event_claim_task_message_claim_failed => 'No se pudo reclamar';

  @override
  String get event_claim_task_message_task_claim =>
      'Esta tarea ya fue reclamada';

  @override
  String get event_claim_task_message_incomplete_task =>
      'La tarea aún no está completada';

  @override
  String get event_task_list_label_task_load => 'Cargando tareas…';

  @override
  String get event_task_list_label_task_current => 'No hay tareas por ahora';

  @override
  String get event_task_list_label_task_login_progress =>
      'Inicia sesión para ver el progreso de las tareas del evento';

  @override
  String get event_milestone_progress_label_reward_load =>
      'Cargando recompensas acumuladas…';

  @override
  String get event_milestone_progress_label_reward_current =>
      'No hay recompensas acumuladas por ahora';

  @override
  String event_build_with_total_message_current(Object totalEarned) {
    return 'Actual  $totalEarned';
  }

  @override
  String get event_progress_ref_message_redeem_confirm => 'Confirmar canje';

  @override
  String event_progress_ref_message_redeem_flowers(
      Object itemName, Object price, Object rewardAmount, Object value1) {
    return '¿Usar $value1 $price para canjear “$itemName”?\n\nDespués del canje recibirás $rewardAmount Flores.';
  }

  @override
  String event_progress_ref_message_redeem(
      Object itemName, Object price, Object value1) {
    return '¿Usar $value1 $price para canjear “$itemName”?';
  }

  @override
  String event_progress_ref_message_redeem_success_flowers(
      Object returnedReward) {
    return '¡Canje exitoso! Recibiste $returnedReward Flores';
  }

  @override
  String event_progress_ref_message_event_collection_redeem_success_add(
      Object itemName) {
    return '¡Canje exitoso! “$itemName” se añadió a la colección del evento';
  }

  @override
  String get event_progress_ref_message_redeem_failed => 'El canje falló';

  @override
  String get event_progress_ref_message_redeem_variant_b =>
      'Este objeto ya fue canjeado';

  @override
  String get event_progress_ref_message_insufficient =>
      'No hay suficiente moneda';

  @override
  String event_progress_ref_message_insufficient_variant_b(Object value1) {
    return 'No hay suficiente $value1';
  }

  @override
  String get event_progress_ref_message_redeem_variant_c => 'Canjear';

  @override
  String get event_progress_ref_message_redeem_variant_d => 'Canjeado';

  @override
  String event_message_redeem_flowers(Object rewardAmount) {
    return 'Después del canje recibirás $rewardAmount Flores';
  }

  @override
  String event_message_redeem(Object redeemedCount) {
    return 'Canjeado $redeemedCount veces';
  }

  @override
  String get event_message_event_shop_login =>
      'Inicia sesión para usar la tienda del evento';

  @override
  String get event_message_redeem_current =>
      'No hay objetos disponibles para canjear por ahora';

  @override
  String event_shop_item_card_message_flowers(Object rewardAmount) {
    return 'Recibe $rewardAmount Flores';
  }

  @override
  String get event_message_insufficient => 'Insuficiente';

  @override
  String get notification_message_player => 'Imagen adjunta por el jugador';

  @override
  String notification_message_qixi_letter(Object value1) {
    return 'Carta de Qixi de $value1';
  }

  @override
  String recommendation_remaining_label_days(Object value1) {
    return 'Quedan $value1 días';
  }

  @override
  String recommendation_remaining_label_hours(Object value1) {
    return 'Quedan $value1 horas';
  }

  @override
  String get settings_subtitle_character_days =>
      'Deja que tu personaje favorito te acompañe cada día';

  @override
  String moment_notification_comment_on_character_post(
      Object authorName, Object commentText, Object senderNickname) {
    return '$senderNickname dejó un comentario para $authorName: “$commentText”';
  }

  @override
  String get inbox_content_text_message_customer_service_message_send =>
      'Mensajes enviados a atención al cliente';

  @override
  String get character_edit_relationship_none_label => 'Ninguno';

  @override
  String get auth_cancel_account_deletion_failed =>
      'No se pudo cancelar la eliminación de la cuenta. Inténtalo de nuevo más tarde.';

  @override
  String get auth_delete_account_failed => 'No se pudo eliminar la cuenta';

  @override
  String get auth_request_account_deletion_failed =>
      'No se pudo solicitar la eliminación de la cuenta. Inténtalo de nuevo más tarde.';

  @override
  String get theme_font_shiguang_serif => 'Shiguang Serif';

  @override
  String get theme_font_clean_sans => 'Sans Claro';

  @override
  String get theme_font_system => 'Fuente del sistema';

  @override
  String get theme_font_shiguang_serif_description =>
      'Suave y literaria, ideal para una lectura inmersiva';

  @override
  String get theme_font_clean_sans_description =>
      'Clara y nítida, cómoda para sesiones de lectura largas';

  @override
  String get theme_font_system_description =>
      'Seguir la fuente predeterminada del sistema del dispositivo';

  @override
  String get font_selection_serif_name => 'Noto Serif TC';

  @override
  String get font_selection_sans_name => 'Noto Sans TC';

  @override
  String get font_selection_system_name => 'Fuente del sistema';

  @override
  String get font_selection_serif_description =>
      'Tipografía con serifas elegante para una lectura inmersiva.';

  @override
  String get font_selection_sans_description =>
      'Tipografía sin serifas clara y suave.';

  @override
  String get font_selection_system_description =>
      'Usar la fuente predeterminada del dispositivo.';

  @override
  String get font_selection_preview_sentence =>
      'Escribe otro capítulo de tu historia con esa persona especial.';

  @override
  String get avatar_frame_error_generic => 'Error';

  @override
  String get avatar_frame_sign_in_required => 'Inicia sesión primero';

  @override
  String get avatar_frame_default_name => 'Marco de avatar del evento';

  @override
  String get background_exclusive_photos_tab => 'Fotos exclusivas';

  @override
  String get background_world_sign_in_chat =>
      'Inicia sesión y entra en un chat de mundo';

  @override
  String get background_world_photo_load_error => 'Error';

  @override
  String get background_world_no_photos => 'No hay fotos del mundo disponibles';

  @override
  String get background_world_cover => 'Portada del mundo';

  @override
  String get background_world_cover_confirm =>
      '¿Quieres usar la portada del mundo como fondo de este chat?';

  @override
  String get background_world_default_limited => 'Fondo limitado';

  @override
  String get background_world_default_character => 'Personaje';

  @override
  String get background_world_no_character_photos =>
      'No hay fotos de personajes disponibles';

  @override
  String background_world_unlock_required(int count) {
    return 'Se necesitan $count puntos de afinidad para desbloquear';
  }

  @override
  String background_world_character_confirm(String name) {
    return '¿Usar la foto de «$name» como fondo del chat del mundo?';
  }

  @override
  String background_world_affection_count(int count) {
    return '$count de afinidad';
  }

  @override
  String get reply_selection => 'Opciones de respuesta';

  @override
  String get chat_home_character_tab => 'Chats con personajes';

  @override
  String get chat_home_world_tab => 'Mundos abiertos';

  @override
  String get chat_home_world_error_generic => 'Error';

  @override
  String get chat_home_world_pinned => 'Chat del mundo fijado';

  @override
  String get chat_home_world_deleted =>
      'Se eliminaron el chat del mundo y su historial';

  @override
  String get chat_home_world_action_done => 'Listo';

  @override
  String get chat_home_world_rename_title => 'Ponle nombre a este recuerdo';

  @override
  String chat_home_world_delete_confirm(String name) {
    return '¿Eliminar el historial de chat de «$name»?\n\nSe eliminarán permanentemente las conversaciones, los resúmenes, las relaciones y las notas. No se podrá deshacer. El mundo publicado por su creador permanecerá.';
  }

  @override
  String get chat_home_world_empty_title =>
      'Aún no hay chats de mundos abiertos';

  @override
  String get chat_home_world_empty_desc =>
      'Empieza a jugar en un mundo abierto para ver aquí tus chats.';

  @override
  String get chat_home_world_unnamed => 'Mundo sin nombre';

  @override
  String get chat_home_world_private_test => 'Prueba privada';

  @override
  String get chat_home_world_no_messages => 'Aún no hay mensajes';

  @override
  String get expand_features => 'Mostrar más funciones';

  @override
  String get chat_sticker_all => 'Todos';

  @override
  String get chat_mode_short_daily => 'Diario';

  @override
  String get chat_mode_short_story => 'Historia';

  @override
  String get chat_mode_short_immersive => 'Inmersivo';

  @override
  String get chat_mode_short_resonance => 'Resonancia';

  @override
  String get chat_mode_short_gemini => 'Chat';

  @override
  String get chat_theater_tool => 'Teatro';

  @override
  String chat_regenerate_insufficient_flowers(int cost) {
    return 'No tienes flores suficientes. Regenerar cuesta $cost flores.';
  }

  @override
  String get chat_regenerate_paid_title => 'Regeneración de pago';

  @override
  String chat_regenerate_paid_confirm(int cost) {
    return 'Has agotado las regeneraciones gratuitas de hoy. Esta regeneración costará $cost flores en el modo actual. ¿Continuar?';
  }

  @override
  String get chat_generic_error => 'Error';

  @override
  String get chat_regenerate_confirm => 'Confirmar';

  @override
  String get comment_add_photo => 'Añadir foto';

  @override
  String get comment_error_generic => 'Error';

  @override
  String creator_profile_report_reason_prompt(String creatorName) {
    return 'Selecciona el motivo por el que quieres denunciar a «$creatorName»:';
  }

  @override
  String get creator_profile_open_worlds => 'Mundos abiertos';

  @override
  String get creator_profile_generic_error => 'Error';

  @override
  String get creator_profile_refresh => 'Actualizar';

  @override
  String get creator_profile_no_open_worlds =>
      'Este creador aún no ha publicado ningún mundo abierto.';

  @override
  String get creator_profile_unnamed_world => 'Mundo sin nombre';

  @override
  String get creator_program_required_fields =>
      'Introduce tu enfoque creativo y el motivo de tu solicitud.';

  @override
  String get creator_program_submitted =>
      'Solicitud enviada. La revisión tarda entre 1 y 3 días.';

  @override
  String get creator_program_error => 'Error';

  @override
  String get creator_program_login_required =>
      'Inicia sesión antes de solicitar acceso al programa de creadores.';

  @override
  String get creator_program_title => 'Programa de creadores';

  @override
  String get creator_program_headline =>
      'Haz que más personas descubran tus creaciones';

  @override
  String get creator_program_intro =>
      'Si tienes creaciones públicas, puedes solicitar unirte al programa de creadores de 《戀戀拾光》. Revisaremos tu solicitud en un plazo de 1 a 3 días.';

  @override
  String get creator_program_benefits_title => 'Ventajas del programa';

  @override
  String get creator_program_benefit_dashboard =>
      'Panel del creador: consulta seguidores, personajes públicos, me gusta y nuevos seguidores del mes.';

  @override
  String get creator_program_benefit_fans =>
      'Comunidad: envía cartas, gestiona seguidores y ofrece recompensas con tus flores.';

  @override
  String get creator_program_benefit_exposure =>
      'Difusión oficial: los personajes nuevos pueden aparecer en Instagram y en las recomendaciones del juego.';

  @override
  String get creator_program_benefit_monthly =>
      'Recompensa mensual: publica al menos 3 personajes nuevos en el mes y recibe 520 flores al mes siguiente.';

  @override
  String get creator_program_benefit_merch =>
      'Colaboración en productos: si tus personajes participan en productos o cajas de regalo oficiales, puedes recibir una recompensa económica según el proyecto.';

  @override
  String creator_program_last_review_note(String reason) {
    return 'Notas de la revisión anterior: $reason';
  }

  @override
  String get creator_program_apply_heading => 'Solicitar ingreso';

  @override
  String get creator_program_direction_label => 'Enfoque creativo';

  @override
  String get creator_program_direction_hint =>
      'Por ejemplo: romance actual, histórico, fantasía, BL, GL…';

  @override
  String get creator_program_reason_label => 'Motivo para unirte al programa';

  @override
  String get creator_program_reason_hint =>
      'Cuéntanos cómo quieres desarrollar tus personajes y conectar con tus seguidores.';

  @override
  String get creator_program_social_label => 'Enlace social (opcional)';

  @override
  String get creator_program_social_hint =>
      'Instagram, Threads, sitio web personal, etc.';

  @override
  String get creator_program_submit => 'Enviar solicitud';

  @override
  String get creator_program_public_character_note =>
      'Antes de enviar, el sistema comprobará que tengas al menos un personaje público.';

  @override
  String get creator_program_status_pending => 'Solicitud en revisión';

  @override
  String get creator_program_status_pending_desc =>
      'Recibimos tu solicitud. La revisión tarda de 1 a 3 días. Te avisaremos por el buzón del juego.';

  @override
  String get creator_program_status_approved =>
      '¡Estado de creador aprobado! 🎉';

  @override
  String get creator_program_status_approved_desc =>
      '¡Bienvenido al programa de creadores de 《戀戀拾光》! El panel, la gestión de seguidores y los banners de recomendaciones se vincularán con este estado en próximas funciones.';

  @override
  String get creator_program_status_suspended => 'Estado de creador suspendido';

  @override
  String get creator_program_status_suspended_desc =>
      'Las funciones exclusivas para creadores no están disponibles temporalmente. Consulta el aviso oficial en el buzón del juego.';

  @override
  String get creator_program_status_revoked => 'Estado de creador revocado';

  @override
  String get creator_program_status_revoked_desc =>
      'Las funciones exclusivas para creadores no están disponibles. Si tienes dudas, contacta con soporte.';

  @override
  String get creator_program_status_title => 'Estado de creador';

  @override
  String creator_program_current_status(String status) {
    return 'Estado actual: $status';
  }

  @override
  String creator_program_official_note(String reason) {
    return 'Nota oficial: $reason';
  }

  @override
  String get creator_dashboard_error1 => 'Error';

  @override
  String get creator_dashboard_access_title1 => 'Panel de creadores';

  @override
  String get creator_dashboard_status_notice_title1 =>
      'Creator Dashboard Access Notice';

  @override
  String get creator_dashboard_apply_title1 =>
      'Solicitar acceso al panel de creadores';

  @override
  String get creator_dashboard_access_subtitle1 =>
      'Estadísticas de personajes · Nuevos seguidores y bajas · Gestión de seguidores';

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
  String get creator_dashboard_my_characters1 => 'Mis personajes';

  @override
  String get creator_dashboard_my_worlds1 => 'Mis mundos abiertos';

  @override
  String get creator_dashboard_create_world1 => 'Crear mundo abierto';

  @override
  String get creator_dashboard_public_worlds1 => 'Mundos publicados';

  @override
  String get creator_dashboard_public_worlds_hint1 =>
      'Other players can explore';

  @override
  String get creator_dashboard_private_worlds1 => 'Mundos privados';

  @override
  String get creator_dashboard_private_worlds_hint1 =>
      'Only you can view and edit';

  @override
  String get creator_dashboard_world_drafts1 => 'Borradores de mundos';

  @override
  String get creator_dashboard_world_drafts_hint1 => 'Worlds not yet finished';

  @override
  String get creator_dashboard_no_drafts1 => 'No drafts yet';

  @override
  String get creator_dashboard_no_worlds1 => 'No worlds yet';

  @override
  String get creator_dashboard_unnamed_world1 => 'Mundo sin título';

  @override
  String get creator_dashboard_delete_world_draft1 => 'Delete world draft';

  @override
  String get creator_dashboard_private_test1 => 'Prueba privada';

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
  String get creator_dashboard_confirm_send1 => 'Confirmar envío';

  @override
  String get creator_dashboard_form_heading1 =>
      'Apply for the Lianlian Shiguang Creator Dashboard';

  @override
  String get creator_dashboard_form_description1 =>
      'Tell us about your creative direction and how you plan to use character analytics and follower management. This is not a partnership contract.';

  @override
  String get creator_dashboard_direction_label1 => 'Orientación creativa';

  @override
  String get creator_dashboard_direction_hint1 =>
      'Por ejemplo: romance actual, histórico, fantasía, BL, GL…';

  @override
  String get creator_dashboard_reason_label1 =>
      'Motivo para solicitar el panel';

  @override
  String get creator_dashboard_reason_hint1 =>
      'Share your experience and which dashboard features you need';

  @override
  String get creator_dashboard_sending1 => 'Enviando…';

  @override
  String get creator_dashboard_submit1 => 'Solicitar acceso al panel';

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
  String get creator_support_page_title1 => 'Centro de ayuda';

  @override
  String get creator_support_new_report1 => 'Nueva consulta';

  @override
  String get creator_support_error1 => 'Error';

  @override
  String get creator_support_no_cases1 => 'No hay consultas todavía';

  @override
  String get creator_support_unread1 => 'Sin leer';

  @override
  String get creator_support_load_more1 => 'Cargar más';

  @override
  String get creator_support_category_label1 => 'Categoría';

  @override
  String get creator_support_character_optional1 =>
      'Personaje relacionado (opcional)';

  @override
  String get creator_support_no_character1 => 'Sin personaje';

  @override
  String get creator_support_report_title1 => 'Título de la consulta';

  @override
  String get creator_support_report_description1 => 'Descripción del problema';

  @override
  String creator_support_select_images1(int count) {
    return 'Elegir capturas ($count/3, menos de 2 MB cada una)';
  }

  @override
  String get creator_support_images_private1 =>
      'Solo el creador y el equipo oficial pueden ver las capturas.';

  @override
  String get creator_support_submitting1 => 'Enviando…';

  @override
  String get creator_support_submit1 => 'Confirmar envío';

  @override
  String get creator_support_image_too_large1 =>
      'La imagen supera los 2 MB. Elige otra.';

  @override
  String get creator_support_fill_title_description1 =>
      'Introduce un título y una descripción.';

  @override
  String get creator_support_case_sent1 => 'Consulta enviada';

  @override
  String creator_support_case_sent_partial1(int count) {
    return 'Consulta enviada, pero falló la carga de $count capturas';
  }

  @override
  String get creator_support_detail_title1 => 'Detalles de la consulta';

  @override
  String get creator_support_image_max1 =>
      'Cada captura debe pesar menos de 2 MB';

  @override
  String get creator_support_jpg_png_only1 => 'Solo JPG / PNG';

  @override
  String get creator_support_reply_sent1 => 'Respuesta enviada';

  @override
  String creator_support_reply_sent_partial1(int count) {
    return 'Mensaje enviado, pero falló la carga de $count imágenes';
  }

  @override
  String get creator_support_empty_content1 =>
      'El contenido no puede estar vacío';

  @override
  String get creator_support_recall_message1 => 'Retirar mensaje';

  @override
  String get creator_support_delete_message1 => 'Eliminar mensaje';

  @override
  String get creator_support_recall_warning1 =>
      'Ambas partes verán «Este mensaje se ha retirado» y los adjuntos no estarán disponibles.';

  @override
  String get creator_support_delete_warning1 =>
      'Ocultar solo para ti; la otra persona conservará el mensaje.';

  @override
  String get creator_support_cancel1 => 'Cancelar';

  @override
  String get creator_support_confirm1 => 'Confirmar';

  @override
  String get creator_support_operation_success1 => 'Operación completada';

  @override
  String get creator_support_edit_message1 => 'Editar mensaje';

  @override
  String creator_support_recall_remaining1(int seconds) {
    return 'Retirar mensaje (quedan $seconds s)';
  }

  @override
  String get creator_support_recall_expired1 => 'Retirar mensaje (más de 60 s)';

  @override
  String get creator_support_case_updated1 => 'Consulta actualizada';

  @override
  String get creator_support_loading1 => 'Cargando…';

  @override
  String creator_support_creator_uid1(String uid) {
    return 'UID del creador: $uid';
  }

  @override
  String get creator_support_internal_note1 =>
      'Notas internas (ocultas al creador)';

  @override
  String get creator_support_save_internal_note1 => 'Guardar notas internas';

  @override
  String get creator_support_case_images1 => 'Capturas de la consulta';

  @override
  String get creator_support_official1 => 'Equipo oficial de Lianlian Shiguang';

  @override
  String get creator_support_creator1 => 'Creador';

  @override
  String get creator_support_recalled1 => 'Este mensaje se ha retirado';

  @override
  String get creator_support_edited1 => 'Editado';

  @override
  String get creator_support_reply_hint1 => 'Escribe una respuesta…';

  @override
  String get creator_support_attach_image1 => 'Adjuntar capturas (máx. 3)';

  @override
  String get creator_support_send1 => 'Enviar';

  @override
  String get creator_support_admin_title1 =>
      'Gestión de consultas de creadores';

  @override
  String get creator_support_new_reply1 => 'Nueva respuesta';

  @override
  String get creator_support_load_more_cases1 => 'Cargar más consultas';

  @override
  String get creator_support_image_load_error1 =>
      'No se pudo cargar la captura';

  @override
  String get creator_support_edit_hint1 => 'Editar contenido del mensaje';

  @override
  String get creator_support_save1 => 'Guardar';

  @override
  String get creator_support_status_pending1 => 'Pendiente';

  @override
  String get creator_support_status_progress1 => 'En curso';

  @override
  String get creator_support_status_waiting1 => 'Esperando detalles';

  @override
  String get creator_support_status_resolved1 => 'Resuelto';

  @override
  String get creator_support_cat_character1 => 'Gestión de personajes';

  @override
  String get creator_support_cat_ai1 => 'Problema de interacción con IA';

  @override
  String get creator_support_cat_dashboard1 => 'Panel de creador';

  @override
  String get creator_support_cat_cooperation1 => 'Colaboraciones y beneficios';

  @override
  String get creator_support_cat_other1 => 'Otros problemas';

  @override
  String get desktop_widget_size_small1 => 'Pequeño';

  @override
  String get desktop_widget_size_medium1 => 'Mediano';

  @override
  String get desktop_widget_size_large1 => 'Grande';

  @override
  String get desktop_widget_cancel1 => 'Cancelar';

  @override
  String get desktop_widget_delete1 => 'Eliminar';

  @override
  String desktop_widget_days_remaining1(int days) {
    return 'Quedan $days días';
  }

  @override
  String get desktop_widget_days_today1 => '¡Es hoy!';

  @override
  String desktop_widget_days_elapsed1(int days) {
    return 'Hace $days días';
  }

  @override
  String get desktop_widget_daily_quote1 => 'Frase del día';

  @override
  String get desktop_widget_update_daily1 => 'Actualizar una vez al día';

  @override
  String get desktop_widget_character_birthday1 => 'Cumpleaños del personaje';

  @override
  String get desktop_widget_change1 => 'Cambiar';

  @override
  String get desktop_widget_mood1 => 'Estado de ánimo';

  @override
  String get desktop_widget_current_state1 => 'Estado actual';

  @override
  String get desktop_widget_location1 => 'Ubicación';

  @override
  String get desktop_widget_relationship1 => 'Relación';

  @override
  String get desktop_widget_outfit1 => 'Vestimenta';

  @override
  String get desktop_widget_weather1 => 'Clima';

  @override
  String get desktop_widget_thought1 => 'Pensamientos';

  @override
  String get desktop_widget_action1 => 'Acciones';

  @override
  String get desktop_widget_affinity1 => 'Afinidad';

  @override
  String get desktop_widget_character_status1 => 'Estado del personaje';

  @override
  String get desktop_widget_no_posts1 =>
      'Aún no hay publicaciones del personaje';

  @override
  String get desktop_widget_crop_position1 => 'Ajustar posición del personaje';

  @override
  String get desktop_widget_crop_action1 =>
      'Ampliar / arrastrar para encuadrar';

  @override
  String get desktop_widget_crop_hint1 =>
      'Usa dos dedos para ampliar y uno para arrastrar sin mover toda la página.';

  @override
  String get desktop_widget_crop_title1 => 'Ajustar encuadre del personaje';

  @override
  String get desktop_widget_reset1 => 'Restablecer';

  @override
  String get desktop_widget_crop_instructions1 =>
      'Arrastra con un dedo para mover y pellizca con dos para cambiar el tamaño. El marco muestra lo que se verá en el widget.';

  @override
  String desktop_widget_crop_position_scale1(int x, int y, String scale) {
    return 'Posición: $x% / $y% · Zoom: $scale×';
  }

  @override
  String get desktop_widget_apply1 => 'Aplicar';

  @override
  String get desktop_widget_just_posted1 => 'Acaba de publicar algo';

  @override
  String get desktop_widget_important_day1 => 'Día especial';

  @override
  String get desktop_widget_no_date1 => 'Sin fecha seleccionada';

  @override
  String get desktop_widget_first_met1 => 'El día que nos conocimos';

  @override
  String get desktop_widget_error1 => 'Error';

  @override
  String get event_memory_select_character_title1 => 'Seleccionar personaje';

  @override
  String get event_memory_my_characters1 => 'Mis personajes';

  @override
  String get event_memory_friend_characters1 => 'Personajes amigos';

  @override
  String get event_memory_friend_badge1 => 'Amigo';

  @override
  String get event_memory_unnamed_character1 => 'Personaje sin nombre';

  @override
  String get event_memory_generic_error1 => 'Error';

  @override
  String get memory_collection_title1 => 'Colección de recuerdos';

  @override
  String get memory_collection_avatar_frames1 => 'Marcos de avatar';

  @override
  String get memory_collection_stickers1 => 'Pegatinas';

  @override
  String get memory_collection_memories1 => 'Recuerdos';

  @override
  String get memory_collection_try_again1 => 'Inténtalo de nuevo más tarde.';

  @override
  String get memory_collection_error1 => 'Error';

  @override
  String get memory_collection_chat_background1 => 'Fondos de chat';

  @override
  String get memory_collection_got_it1 => 'Entendido';

  @override
  String get memory_collection_not_now1 => 'Ahora no';

  @override
  String get memory_collection_confirm_delete1 => 'Confirmar eliminación';

  @override
  String get memory_collection_close1 => 'Cerrar';

  @override
  String get memory_collection_delete1 => 'Eliminar';

  @override
  String get memory_collection_image_preparing1 => 'Preparando imagen';

  @override
  String get memory_collection_remove_favorite1 => 'Quitar de la colección';

  @override
  String get memory_collection_removed1 => 'Eliminado de la colección';

  @override
  String get event_memory_performance_opening1 =>
      'Hay momentos que permanecen,\naunque la historia termine.';

  @override
  String get event_memory_performance_generic_error1 => 'Error';

  @override
  String get event_memory_performance_collected1 => 'Guardado';

  @override
  String get event_memory_performance_saving1 => 'Guardando…';

  @override
  String get event_memory_performance_save_gallery1 => 'Guardar en la galería';

  @override
  String get event_memory_performance_done1 => 'Listo';

  @override
  String get event_memory_performance_uncollect_title1 =>
      '¿Quitar de la colección?';

  @override
  String get event_memory_performance_not_now1 => 'Ahora no';

  @override
  String get event_memory_performance_uncollect1 => 'Quitar de la colección';

  @override
  String get event_memory_performance_uncollected1 =>
      'Se quitó de la colección';

  @override
  String get event_memory_performance_login_to_collect1 =>
      'Inicia sesión para guardar este recuerdo';

  @override
  String get event_memory_performance_web_gallery_unsupported1 =>
      'La versión web no permite guardar directamente en la galería del teléfono';

  @override
  String get event_memory_performance_gallery_permission1 =>
      'Se necesita permiso para acceder a las fotos';

  @override
  String get event_memory_performance_image_not_ready1 =>
      'La imagen aún no está lista. Inténtalo de nuevo';

  @override
  String get event_memory_performance_gallery_saved1 =>
      'Guardado en la galería';

  @override
  String get event_memory_performance_skip1 => 'Omitir';

  @override
  String get event_memory_performance_memory_label1 => 'Recuerdo';

  @override
  String get event_memory_performance_tap_continue1 => 'Toca para continuar';

  @override
  String get event_memory_performance_tap_show_full1 =>
      'Toca para mostrar todo el texto';

  @override
  String get event_memory_performance_brand_limited_memory1 =>
      'Lianlian Shiguang · Recuerdo limitado';

  @override
  String get event_ended1 => 'Evento finalizado';

  @override
  String get event_default_name1 => 'Evento por tiempo limitado';

  @override
  String get event_default_subtitle1 =>
      'Crea recuerdos especiales con él esta temporada.';

  @override
  String get event_currency_default1 => 'Moneda del evento';

  @override
  String get event_tasks_today1 => 'Misiones de hoy';

  @override
  String event_tasks_subtitle1(String currency) {
    return 'Completa misiones, consigue $currency y desbloquea contenido exclusivo.';
  }

  @override
  String get event_milestones_title1 => 'Progreso acumulado';

  @override
  String event_milestones_subtitle1(String currency) {
    return 'Acumula $currency y reclama recompensas exclusivas.';
  }

  @override
  String get event_memory_title1 => 'Recuerdos exclusivos';

  @override
  String get event_memory_subtitle1 =>
      'Conserva un recuerdo especial de este evento.';

  @override
  String get event_shop_title1 => 'Tienda del evento';

  @override
  String event_shop_subtitle1(String currency) {
    return 'Canjea $currency por recompensas exclusivas.';
  }

  @override
  String get event_info_title1 => 'Detalles del evento';

  @override
  String get event_info_default1 =>
      'Completa las misiones indicadas para obtener moneda del evento.\nLas recompensas canjeadas se entregarán según las reglas.\nLa moneda no utilizada se gestionará según las reglas al finalizar.';

  @override
  String get event_generic_error1 => 'Error';

  @override
  String get event_task_default1 => 'Misión del evento';

  @override
  String get event_claimed1 => 'Reclamado';

  @override
  String get event_claim1 => 'Reclamar';

  @override
  String get event_in_progress1 => 'En curso';

  @override
  String get event_reward_default1 => 'Recompensa exclusiva';

  @override
  String get event_product_default1 => 'Artículo del evento';

  @override
  String get event_cancel1 => 'Cancelar';

  @override
  String get event_confirm_exchange1 => 'Confirmar canje';

  @override
  String get event_limited_product1 => 'Artículo exclusivo';

  @override
  String event_insufficient_currency1(String currency) {
    return 'No tienes suficiente $currency';
  }

  @override
  String get event_close1 => 'Cerrar';

  @override
  String event_redeemed_count_limit1(int count, int max) {
    return 'Canjeado $count / $max veces';
  }

  @override
  String event_redeemed_count1(int count) {
    return 'Canjeado $count veces';
  }

  @override
  String get event_redeemed1 => 'Canjeado';

  @override
  String get event_exchange1 => 'Canjear';

  @override
  String get login_account_deletion_started1 =>
      'Eliminación de la cuenta en curso';

  @override
  String get login_account_deletion_expired_description1 =>
      'Ha expirado el plazo de tres días para cancelar la eliminación. Ya no se puede recuperar esta cuenta. Si necesitas ayuda, ponte en contacto con soporte.';

  @override
  String get login_account_deletion_confirm1 => 'Aceptar';

  @override
  String get event_memory_limited_title1 => 'Recuerdo exclusivo';

  @override
  String get moment_detail_add_photo1 => 'Añadir foto';

  @override
  String get moment_detail_error1 => 'Error';

  @override
  String get notification_claim_before_delete1 =>
      'Recoge las flores antes de eliminar el mensaje del regalo';

  @override
  String get notification_error1 => 'Error';

  @override
  String get notification_creator_gift_already_claimed1 =>
      'Ya has reclamado estas flores';

  @override
  String notification_creator_gift_claim_success1(Object amount) {
    return '¡Has recibido $amount flores!';
  }

  @override
  String get notification_creator_gift_title1 => 'Regalo del creador';

  @override
  String notification_creator_gift_amount1(Object amount) {
    return '$amount flores';
  }

  @override
  String get notification_creator_gift_claimed1 => 'Reclamado';

  @override
  String get notification_creator_gift_claiming1 => 'Reclamando…';

  @override
  String get notification_creator_gift_claim_button1 => 'Recoger flores';

  @override
  String get notification_support_subject1 => 'Asunto enviado por el jugador';

  @override
  String get notification_support_content1 =>
      'Contenido enviado por el jugador';

  @override
  String get notification_support_reported1 => 'Contenido denunciado';

  @override
  String get notification_support_reply1 => 'Respuesta de soporte';

  @override
  String get notification_share_mail1 => 'Compartir mensaje';

  @override
  String get notification_original_question1 => 'Tu consulta original';

  @override
  String get notification_preferences_chat_title1 => 'Chats con personajes';

  @override
  String get notification_preferences_chat_subtitle1 =>
      'Notificaciones push de respuestas de personajes';

  @override
  String get notification_preferences_moments_title1 => 'Publicaciones nuevas';

  @override
  String get notification_preferences_moments_subtitle1 =>
      'Publicaciones de creadores y personajes que sigues';

  @override
  String get notification_preferences_social_title1 =>
      'Notificaciones sociales';

  @override
  String get notification_preferences_social_subtitle1 =>
      'Me gusta, comentarios, seguidores e interacciones con personajes';

  @override
  String get notification_preferences_announcements_title1 =>
      'Anuncios oficiales';

  @override
  String get notification_preferences_announcements_subtitle1 =>
      'Notificaciones de anuncios oficiales generales';

  @override
  String get notification_preferences_events_title1 =>
      'Recordatorios de eventos';

  @override
  String get notification_preferences_events_subtitle1 =>
      'Avisos de eventos próximos a finalizar';

  @override
  String get notification_preferences_save_failed1 =>
      'No se pudieron guardar las preferencias de notificación. Inténtalo más tarde.';

  @override
  String get notification_preferences_page_title1 =>
      'Preferencias de notificaciones';

  @override
  String get notification_preferences_login_required1 =>
      'Inicia sesión en tu cuenta';

  @override
  String get notification_preferences_load_failed1 =>
      'No se pudieron cargar las preferencias de notificación. Inténtalo más tarde.';

  @override
  String get notification_preferences_footer1 =>
      'Estos ajustes se sincronizan en todos los dispositivos de la misma cuenta de jugador. Los permisos de notificación del sistema deben configurarse en cada dispositivo. Desactivar las notificaciones push no elimina el buzón del juego ni las notificaciones ya recibidas.';

  @override
  String get official_studio_text_0011 =>
      'Guide completed, but the viewed status could not sync and may appear again.';

  @override
  String get official_studio_text_0021 => 'Inicia sesión primero';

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
  String get official_studio_text_0101 => 'Gestión de seguidores';

  @override
  String get official_studio_text_0111 => 'View and remove followers';

  @override
  String get official_studio_text_0121 => 'Estadísticas del creador';

  @override
  String get official_studio_text_0131 =>
      'Character popularity and total play count';

  @override
  String get official_studio_text_0141 => 'Correo de fans';

  @override
  String get official_studio_text_0151 => 'Send messages to your followers';

  @override
  String get official_studio_text_0161 => 'Fan Benefits';

  @override
  String get official_studio_text_0171 => 'Gift your own flowers to followers';

  @override
  String get official_studio_text_0181 => 'Recompensa mensual del creador';

  @override
  String get official_studio_text_0191 =>
      'Publish 3 new characters to claim 300 flowers';

  @override
  String get official_studio_text_0201 => 'Banner del creador';

  @override
  String get official_studio_text_0211 => 'Set your public creator-page banner';

  @override
  String get official_studio_text_0221 => 'Información de colaboración';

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
  String get official_studio_text_0431 => 'Cancelar';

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
  String get official_studio_text_1141 => 'Ir a la tienda';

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
  String get official_studio_text_1281 => 'Buscar seguidores';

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
  String get official_studio_text_1731 => 'Omitir';

  @override
  String get official_studio_text_1741 => 'Anterior';

  @override
  String get official_studio_text_1751 => 'Listo';

  @override
  String get official_studio_text_1761 => 'Siguiente';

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
      'Elige tus tipos de personaje favoritos';

  @override
  String get preference_selection_description1 =>
      'Selecciona de 3 a 5 etiquetas que te gusten para recibir recomendaciones más afines a ti.';

  @override
  String get preference_selection_recommendation_note1 =>
      'Estas preferencias solo sirven para mejorar las recomendaciones. Podrás explorar otros tipos de personajes.';

  @override
  String get preference_selection_selected1 => 'Seleccionadas';

  @override
  String get preference_selection_start1 => 'Empezar a explorar';

  @override
  String preference_selection_max_error1(int count) {
    return 'Puedes seleccionar hasta $count etiquetas.';
  }

  @override
  String get preference_selection_save_failed1 =>
      'No se pudieron guardar tus preferencias. Inténtalo más tarde.';

  @override
  String get preference_group_personality1 => 'Personalidad';

  @override
  String get preference_group_relationship_age1 =>
      'Relación y diferencia de edad';

  @override
  String get preference_group_story1 => 'Ambientación';

  @override
  String get preference_tag_gentle1 => 'Amable';

  @override
  String get preference_tag_cold1 => 'Frío y distante';

  @override
  String get preference_tag_scheming1 => 'Astuto';

  @override
  String get preference_tag_tsundere1 => 'Tsundere';

  @override
  String get preference_tag_loyal1 => 'Leal';

  @override
  String get preference_tag_yandere1 => 'Yandere';

  @override
  String get preference_tag_mysterious1 => 'Misterioso';

  @override
  String get preference_tag_healing1 => 'Reconfortante';

  @override
  String get preference_tag_gap_moe1 => 'Contraste inesperado';

  @override
  String get preference_tag_older1 => 'Mayor';

  @override
  String get preference_tag_younger1 => 'Menor';

  @override
  String get preference_tag_ceo1 => 'Director ejecutivo dominante';

  @override
  String get preference_tag_school1 => 'Instituto';

  @override
  String get preference_tag_workplace1 => 'Trabajo';

  @override
  String get preference_tag_ancient1 => 'Época histórica';

  @override
  String get preference_tag_nonhuman1 => 'No humano';

  @override
  String get private_label1 => 'Privado';

  @override
  String get profile_page_world_tab1 => 'Mundos abiertos';

  @override
  String get profile_page_login_required1 => 'Inicia sesión primero';

  @override
  String get profile_page_world_load_failed1 =>
      'No se pudieron cargar los mundos. Inténtalo más tarde.';

  @override
  String get profile_page_my_worlds1 => 'Mis mundos abiertos';

  @override
  String get profile_page_create_world1 => 'Crear mundo';

  @override
  String get profile_page_worlds_empty1 => 'Todavía no has creado mundos';

  @override
  String get profile_page_worlds_empty_hint1 => 'Crea tu primer mundo';

  @override
  String get profile_page_world_untitled1 => 'Mundo sin nombre';

  @override
  String get profile_page_world_public1 => 'Público';

  @override
  String get profile_page_world_private1 => 'Privado';

  @override
  String profile_page_world_character_count1(int count) {
    return '$count personajes';
  }

  @override
  String get profile_page_world_enter_chat1 => 'Entrar al chat';

  @override
  String get profile_page_world_edit1 => 'Editar';

  @override
  String get profile_page_create_character1 => 'Crear personaje';

  @override
  String get profile_page_event_frame_default1 => 'Marco de avatar del evento';

  @override
  String get public_worlds_explore_title1 => 'Explorar mundos públicos';

  @override
  String get public_worlds_search_tooltip1 => 'Buscar mundos abiertos';

  @override
  String get public_worlds_load_failed1 =>
      'Los mundos públicos no están disponibles temporalmente';

  @override
  String get public_worlds_refresh1 => 'Actualizar';

  @override
  String get public_worlds_empty1 =>
      'Los mundos públicos están en preparación. ¡Pronto habrá novedades!';

  @override
  String get public_worlds_unnamed1 => 'Mundo sin nombre';

  @override
  String get world_explore_subtitle1 =>
      'Adéntrate en mundos diferentes y descubre viajes únicos';

  @override
  String get settings_notification_preferences_title1 =>
      'Preferencias de notificación';

  @override
  String get settings_notification_preferences_subtitle1 =>
      'Elige qué notificaciones recibir y sincroniza la configuración entre dispositivos';

  @override
  String get settings_admin_section1 => 'Administración';

  @override
  String get settings_admin_dashboard1 => 'Panel de administración';

  @override
  String get settings_admin_tools_subtitle1 =>
      'Herramientas internas de administración';

  @override
  String get world_chat_back1 => 'Volver';

  @override
  String get world_chat_mode_tooltip1 =>
      'Modo de respuesta (IA y descuento de flores aún no disponibles)';

  @override
  String get world_chat_menu1 => 'Menú del mundo';

  @override
  String get world_chat_mode_story1 => 'Historia';

  @override
  String get world_chat_mode_immersive1 => 'Inmersión';

  @override
  String get world_chat_mode_resonance1 => 'Resonancia';

  @override
  String get world_chat_mode_interaction1 => 'Interacción';

  @override
  String world_chat_mode_cost1(String mode, int cost) {
    return '$mode · $cost flores';
  }

  @override
  String world_memo_read_failed1(String error) {
    return 'No se pudieron cargar las notas: $error';
  }

  @override
  String get world_memo_sync_failed1 =>
      'La sincronización falló temporalmente. Se muestran las notas cargadas anteriormente.';

  @override
  String get world_memo_server_no_id1 =>
      'El servidor no devolvió un ID de nota';

  @override
  String world_memo_save_failed1(String error) {
    return 'Error al guardar: $error';
  }

  @override
  String get world_memo_delete_title1 => '¿Eliminar nota?';

  @override
  String get world_memo_delete_warning1 => 'No podrás deshacer esta acción.';

  @override
  String get world_memo_cancel1 => 'Cancelar';

  @override
  String get world_memo_delete1 => 'Eliminar';

  @override
  String world_memo_cancel_reminder_failed1(String error) {
    return 'La nota se eliminó, pero no se pudo cancelar el recordatorio del dispositivo anterior: $error';
  }

  @override
  String world_memo_delete_failed1(String error) {
    return 'Error al eliminar: $error';
  }

  @override
  String get world_memo_title1 => 'Notas';

  @override
  String world_memo_world_personal1(String worldName) {
    return '$worldName | Notas personales';
  }

  @override
  String get world_memo_sync_notice1 =>
      'Las horas de los recordatorios se sincronizan entre dispositivos. Se envían avisos a los dispositivos conectados con notificaciones activadas.';

  @override
  String get world_memo_loading1 => 'Cargando…';

  @override
  String get world_memo_empty1 => 'Aún no hay notas. Toca + para añadir una.';

  @override
  String world_memo_reminder_date1(String date) {
    return 'Recordatorio: $date';
  }

  @override
  String get world_memo_reminder_future1 =>
      'La hora del recordatorio debe ser futura';

  @override
  String get world_memo_content_required1 =>
      'Escribe primero el contenido de la nota';

  @override
  String get world_memo_edit_title1 => 'Editar nota';

  @override
  String get world_memo_add_title1 => 'Nueva nota';

  @override
  String get world_memo_content_label1 => 'Contenido de la nota';

  @override
  String get world_memo_content_hint1 => 'Escribe algo que quieras recordar…';

  @override
  String get world_memo_reminder_settings1 => 'Ajustes de recordatorio';

  @override
  String get world_memo_no_reminder1 => 'Sin recordatorio';

  @override
  String get world_memo_reminder_choose1 =>
      'Elige una fecha y hora para el recordatorio en la nube';

  @override
  String get world_memo_clear_reminder1 => 'Borrar fecha del recordatorio';

  @override
  String get world_memo_save1 => 'Guardar nota';

  @override
  String get world_chat_open_world1 => 'Mundo abierto';

  @override
  String get world_chat_flower_sync1 =>
      'No se puede sincronizar el saldo de flores';

  @override
  String get world_chat_web_store_unavailable1 =>
      'Las compras de flores no están disponibles en la web';

  @override
  String get world_chat_sync_unavailable1 =>
      'La sincronización en tiempo real no está disponible. Abre de nuevo el chat para cargar el historial.';

  @override
  String get world_chat_stopped1 =>
      'Generación detenida. No se cobrarán flores.';

  @override
  String get world_chat_cannot_stop1 =>
      'Puede que la respuesta ya esté completa. Revisa el chat y tus flores.';

  @override
  String get world_chat_stop_retry1 =>
      'No se pudo detener. Inténtalo de nuevo.';

  @override
  String get world_chat_connection_failed1 => 'Error de conexión';

  @override
  String get world_chat_network_failed1 => 'Red temporalmente no disponible';

  @override
  String get world_chat_no_regenerate1 => 'No hay respuestas para regenerar';

  @override
  String get world_chat_paid_regenerate1 => 'Regeneración de pago';

  @override
  String get world_chat_cancel1 => 'Cancelar';

  @override
  String get world_chat_confirm1 => 'Confirmar';

  @override
  String get world_chat_no_continue1 => 'No hay historia para continuar';

  @override
  String get world_chat_no_save1 => 'Aún no hay conversaciones para guardar';

  @override
  String get world_chat_loading1 => 'El chat aún está cargando';

  @override
  String get world_chat_unnamed_character1 => 'Personaje sin nombre';

  @override
  String get world_chat_bg_wait1 =>
      'Podrás cambiar el fondo cuando se cargue el chat';

  @override
  String get world_chat_sign_in1 => 'Inicia sesión primero';

  @override
  String get world_chat_choose_mode1 => 'Elegir modo de mundo';

  @override
  String get world_chat_mode_charge_expl1 =>
      'Se cobran flores por respuesta exitosa según el modo; los errores son gratis.';

  @override
  String get world_chat_photo_selected1 => 'Foto seleccionada';

  @override
  String get world_chat_got_it1 => 'Entendido';

  @override
  String get world_chat_status_settings1 => 'Ajustes del estado del mundo';

  @override
  String get world_chat_save_settings1 => 'Guardar ajustes';

  @override
  String get world_chat_status_saved1 =>
      'Preferencias de estado guardadas para este mundo';

  @override
  String get world_chat_not_ready1 => 'El chat del mundo aún no está listo';

  @override
  String get world_chat_enter_first1 => 'Entra primero al chat del mundo';

  @override
  String get world_chat_photo1 => 'Foto';

  @override
  String get world_chat_profile1 => 'Perfil';

  @override
  String get world_chat_interaction1 => 'Interacciones';

  @override
  String get world_chat_theater1 => 'Teatro';

  @override
  String get world_chat_status1 => 'Estado';

  @override
  String get world_chat_secret1 => 'Capítulos secretos';

  @override
  String get world_chat_mood1 => 'Estado de ánimo';

  @override
  String get world_chat_outfit1 => 'Vestimenta';

  @override
  String get world_chat_relationship1 => 'Relación';

  @override
  String get world_chat_thought1 => 'Pensamientos';

  @override
  String get world_chat_weather1 => 'Clima';

  @override
  String get world_chat_current_state1 => 'Estado actual';

  @override
  String get world_chat_action1 => 'Acción';

  @override
  String get world_chat_affinity1 => 'Afinidad';

  @override
  String get world_chat_generating1 => 'El mundo sigue su curso en silencio…';

  @override
  String get world_chat_screenshot1 => 'Compartir captura';

  @override
  String get world_chat_copy1 => 'Copiar contenido';

  @override
  String get world_chat_copied1 => 'Copiado';

  @override
  String get world_chat_edit1 => 'Editar';

  @override
  String get world_chat_delete1 => 'Eliminar';

  @override
  String get world_chat_report1 => 'Denunciar conversación';

  @override
  String get world_chat_feedback1 => 'Enviar sugerencias';

  @override
  String get world_chat_edit_segment1 => 'Editar fragmento del personaje';

  @override
  String get world_chat_save1 => 'Guardar';

  @override
  String get world_chat_updated1 => 'Mensaje actualizado';

  @override
  String get world_chat_delete_segment1 => 'Eliminar fragmento';

  @override
  String get world_chat_deleted_segment1 => 'Fragmento eliminado';

  @override
  String get world_chat_edit_message1 => 'Editar mensaje';

  @override
  String get world_chat_edit_hint1 => 'Modifica tu texto';

  @override
  String get world_chat_delete_conversation1 => 'Eliminar conversación';

  @override
  String get world_chat_no_chat1 => 'Aún no hay conversaciones';

  @override
  String get world_chat_cancel_select1 => 'Cancelar selección';

  @override
  String get world_chat_input_hint1 => 'Escribe vuestra historia…';

  @override
  String get world_chat_screenshot_done1 => 'Tu momento especial está listo';

  @override
  String get world_chat_screenshot_style1 => 'Cambiar colores de captura';

  @override
  String get world_chat_reselect1 => 'Seleccionar de nuevo';

  @override
  String get world_chat_download_share1 => 'Descargar y compartir';

  @override
  String get world_records_summary_title1 => 'Resumen de la historia';

  @override
  String world_records_loaded_count1(int count) {
    return 'Se cargaron $count mensajes, ordenados según la historia.';
  }

  @override
  String get world_records_auto_summary_pending1 =>
      'Solo se muestra un repaso de las conversaciones cargadas; el resumen automático con IA aún no está disponible.';

  @override
  String get world_records_empty_story1 =>
      'Todavía no hay historia para repasar';

  @override
  String get world_records_narrator_name1 => 'Narrador del mundo';

  @override
  String get world_records_relationships_title1 =>
      'Relaciones entre personajes';

  @override
  String get world_records_affinity_note1 =>
      'El afecto se calcula por separado para cada personaje oficial; los NPC temporales no reciben puntos.';

  @override
  String get world_records_empty_characters1 =>
      'Todavía no hay datos de personajes oficiales';

  @override
  String world_records_affinity_score_with_next1(int score, int next) {
    return 'Afecto $score / $next';
  }

  @override
  String world_records_affinity_score_only1(int score) {
    return 'Afecto $score';
  }

  @override
  String world_records_relationship_stage1(int stage) {
    return 'Nivel de relación $stage';
  }

  @override
  String get world_records_local_memo_read_failed1 =>
      'No se pudo cargar la nota local';

  @override
  String get world_records_memo_saved_local1 =>
      'Nota guardada en este dispositivo';

  @override
  String get world_records_memo_save_failed1 => 'No se pudo guardar la nota';

  @override
  String get world_records_memo_unsaved1 => 'Nota sin guardar';

  @override
  String get world_records_memo_save_before_exit1 => '¿Guardar antes de salir?';

  @override
  String get world_records_continue_editing1 => 'Seguir editando';

  @override
  String get world_records_save_and_exit1 => 'Guardar y salir';

  @override
  String get world_records_world_memo_title1 => 'Nota para este mundo';

  @override
  String get world_records_save1 => 'Guardar';

  @override
  String get world_records_memo_local_disclaimer1 =>
      'Nota privada | Esta versión solo se guarda en este dispositivo. No se envía a la IA ni se sincroniza entre dispositivos.';

  @override
  String get world_records_memo_hint1 =>
      'Anota pistas, planes o lo que quieras decirles a los personajes…';

  @override
  String get world_records_narrator_short1 => 'Narrador';

  @override
  String get world_records_summary_service_missing1 =>
      'El servicio de resumen (worldStoryMemory) aún no está implementado. Despliégalo y vuelve a entrar.';

  @override
  String get world_records_summary_load_failed1 =>
      'No se pudo cargar el resumen. Inténtalo de nuevo más tarde.';

  @override
  String get world_records_summary_intro1 =>
      'Cada encuentro y decisión forma parte de la historia. Aquí se guardan las experiencias y relaciones importantes mientras continúa el viaje.';

  @override
  String get world_records_summary_empty1 =>
      'La historia continúa. Pronto aparecerán aquí los capítulos destacados.';

  @override
  String get world_search_title1 => 'Buscar conversaciones';

  @override
  String get world_search_hint1 => 'Buscar personajes, diálogos o narración';

  @override
  String get world_search_clear1 => 'Borrar búsqueda';

  @override
  String get world_search_start1 => 'Introduce una palabra clave para buscar';

  @override
  String world_search_results1(int count) {
    return 'Se encontraron $count resultados';
  }

  @override
  String get world_search_empty_prompt1 =>
      'Busca jugadores, personajes y narración';

  @override
  String get world_search_no_results1 => 'No hay conversaciones coincidentes';

  @override
  String get world_search_unknown_speaker1 => 'Personaje desconocido';

  @override
  String get world_search_collapse1 => 'Contraer';

  @override
  String get world_search_expand1 => 'Expandir';

  @override
  String get world_search_scope1 =>
      'Alcance: los últimos 200 mensajes cargados del chat';

  @override
  String get world_menu_subtitle1 =>
      'Mundo abierto · Funciones disponibles próximamente';

  @override
  String get worldAboutUsTitle => 'Sobre nosotros';

  @override
  String get worldAboutUsAddMemory => 'Añadir recuerdo';

  @override
  String get worldAboutUsEditMemory => 'Editar recuerdo';

  @override
  String get worldAboutUsAddSharedMemory => 'Añadir recuerdo compartido';

  @override
  String get worldAboutUsEditSharedMemory => 'Editar recuerdo compartido';

  @override
  String get worldAboutUsMemoryHint =>
      'Registra relaciones o sucesos compartidos que merezca la pena recordar en la historia de este mundo';

  @override
  String get worldAboutUsCancel => 'Cancelar';

  @override
  String get worldAboutUsSave => 'Guardar';

  @override
  String get worldAboutUsDelete => 'Eliminar';

  @override
  String get worldAboutUsSaved => 'Recuerdo compartido guardado';

  @override
  String worldAboutUsSaveFailed(String error) {
    return 'No se pudo guardar: $error';
  }

  @override
  String get worldAboutUsSavePermissionHint =>
      ' (Comprueba las reglas de acceso de Firestore).';

  @override
  String get worldAboutUsDeleteConfirmTitle =>
      '¿Eliminar el recuerdo compartido?';

  @override
  String get worldAboutUsDeleteConfirmBody =>
      'Una vez eliminado, la IA ya no podrá consultar este recuerdo.';

  @override
  String get worldAboutUsDeleted => 'Recuerdo compartido eliminado';

  @override
  String worldAboutUsDeleteFailed(String error) {
    return 'No se pudo eliminar: $error';
  }

  @override
  String get worldAboutUsSignInRequired =>
      'Inicia sesión para ver los recuerdos compartidos.';

  @override
  String get worldAboutUsDescription =>
      'Aquí se guardan los recuerdos compartidos de esta sala de historia.';

  @override
  String worldAboutUsLoadFailed(String error) {
    return 'No se pudieron cargar los recuerdos. Comprueba los permisos de Firestore: $error';
  }

  @override
  String get worldAboutUsEmpty => 'Todavía no hay recuerdos compartidos.';

  @override
  String get worldAboutUsEditTooltip => 'Editar recuerdo';

  @override
  String get worldAboutUsDeleteTooltip => 'Eliminar recuerdo';

  @override
  String get weeklyRecommendations => 'Recomendaciones de la semana';

  @override
  String get profile_delete_confirm_message =>
      'Esta acción no se puede deshacer. La identidad se desvinculará de los chats que la utilicen, sin eliminar el historial de conversaciones.';

  @override
  String get world_menu_chat_section1 => 'Chat';

  @override
  String get world_menu_search1 => 'Buscar conversaciones';

  @override
  String get world_menu_save_transcript1 => 'Guardar historial de chat';

  @override
  String get world_menu_memories_background1 => 'Recuerdos y fondos';

  @override
  String get world_menu_relations_section1 => 'Relaciones del mundo';

  @override
  String get world_menu_story_summary1 => 'Resumen de la historia';

  @override
  String get world_menu_relationships1 => 'Relaciones entre personajes';

  @override
  String get world_menu_memos1 => 'Notas';

  @override
  String get world_menu_memory_section1 => 'Gestión de recuerdos';

  @override
  String get world_menu_reset_progress1 => 'Reiniciar progreso del mundo';

  @override
  String get world_chat_book_confirm1 => 'Aceptar';

  @override
  String get world_custom_scene_title_required1 =>
      'Introduce un título para la escena.';

  @override
  String get world_custom_scene_description_required1 =>
      'Introduce una descripción de la escena.';

  @override
  String get world_custom_scene_save_failed1 =>
      'No se pudo guardar. Inténtalo de nuevo más tarde.';

  @override
  String get world_custom_scene_edit_title1 => 'Editar escena';

  @override
  String get world_custom_scene_add_title1 => 'Añadir escena';

  @override
  String get world_discovery_share_desc1 =>
      'Entra en el mundo abierto de un creador y comienza tu propia historia.';

  @override
  String world_discovery_share_text1(
      String title, String description, String link) {
    return 'Lianlian Shiguang · Invitación al mundo abierto\n\n«$title»\n\n$description\n\nExplora ahora: $link';
  }

  @override
  String get world_discovery_brand1 => 'Lianlian Shiguang';

  @override
  String get world_discovery_invite1 => 'Invitación al mundo abierto';

  @override
  String get world_discovery_scan1 => 'Escanea para descargar';

  @override
  String get world_discovery_cancel1 => 'Cancelar';

  @override
  String get world_discovery_share_button1 => 'Compartir invitación';

  @override
  String get world_discovery_share_missing_card1 =>
      'No se encontró la tarjeta de invitación';

  @override
  String get world_discovery_share_image_failed1 =>
      'No se pudo crear la imagen para compartir';

  @override
  String get world_discovery_share_failed1 =>
      'No se pudo compartir la invitación. Inténtalo de nuevo.';

  @override
  String get world_discovery_story_open1 => 'Inicio de la historia';

  @override
  String get world_discovery_story_unset1 => 'Aún no hay inicio de historia';

  @override
  String get world_discovery_first_unset1 => 'Aún no hay primera frase';

  @override
  String get world_discovery_background_title1 =>
      'Contexto y descripción del mundo';

  @override
  String world_discovery_era1(String era) {
    return 'Época: $era';
  }

  @override
  String get world_discovery_background_unset1 =>
      'Aún no hay contexto del mundo';

  @override
  String get world_discovery_background_full1 => 'Historia completa del mundo';

  @override
  String get world_discovery_people_unset1 => 'Aún no hay personajes';

  @override
  String get world_discovery_people_intro1 => 'Presentación de personajes';

  @override
  String get world_discovery_appearance_unset1 => 'Sin descripción física';

  @override
  String get world_discovery_creator_unset1 => 'No hay datos del creador';

  @override
  String get world_discovery_creator1 => 'Creador';

  @override
  String get world_discovery_creator_load_failed1 =>
      'No se pudieron cargar los datos del creador';

  @override
  String world_discovery_world_load_failed1(String error) {
    return 'Error al cargar el mundo abierto: $error';
  }

  @override
  String get world_discovery_unpublished1 => 'Este mundo no es público';

  @override
  String get world_discovery_open_world1 => 'Mundo abierto';

  @override
  String get world_discovery_share_tooltip1 => 'Compartir mundo abierto';

  @override
  String get world_discovery_world_background1 => 'Contexto del mundo';

  @override
  String get world_edit_custom_status_title1 =>
      'Formato de respuesta / barra de estado personalizados';

  @override
  String get world_edit_custom_status_hint1 =>
      'Opcional. Configura una plantilla de barra de estado para las interacciones del mundo, como la hora, la ubicación o el estado de los personajes. No forma parte de la descripción pública.';

  @override
  String get world_edit_custom_status_field1 =>
      'Contenido de la barra de estado personalizada';

  @override
  String get world_discovery_not_playable1 =>
      'Este mundo abierto aún no está disponible para jugar.';

  @override
  String get world_discovery_enter1 => 'Entrar al mundo';

  @override
  String get world_edit_login_required1 => 'Inicia sesión primero';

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
  String get world_edit_save_draft_question1 => '¿Guardar borrador?';

  @override
  String get world_edit_save_draft_explain1 =>
      '¿Guardar este mundo antes de salir? Se perderán los cambios no guardados.';

  @override
  String get world_edit_discard1 => 'No guardar';

  @override
  String get world_edit_cancel1 => 'Cancelar';

  @override
  String get world_edit_save_draft1 => 'Guardar borrador';

  @override
  String get world_edit_world_name1 => 'Nombre del mundo abierto *';

  @override
  String get world_edit_world_images1 =>
      'World images (up to 6; first image is the cover)';

  @override
  String get world_edit_cover1 => 'Portada';

  @override
  String get world_edit_set_cover1 => 'Establecer como portada';

  @override
  String get world_edit_short_pitch1 =>
      'One-line card description (optional, up to 60 characters)';

  @override
  String get world_edit_public_summary1 => 'Public world description ';

  @override
  String get world_edit_creator_message_optional1 =>
      'Mensaje del creador (opcional)';

  @override
  String get world_discovery_creator_message1 => 'Mensaje del creador';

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
  String get world_edit_main_characters1 => 'Personajes principales';

  @override
  String get world_edit_main_subtitle1 =>
      'Important characters who appear frequently in this world';

  @override
  String get world_edit_npc_subtitle1 =>
      'Other characters who may become interaction partners as the story unfolds';

  @override
  String world_edit_people_count1(int count) {
    return '$count personajes';
  }

  @override
  String get world_edit_role_unset1 => 'Role / occupation not set';

  @override
  String get world_edit_remove_person1 => 'Remove character';

  @override
  String world_edit_add_person1(String type) {
    return 'Añadir $type';
  }

  @override
  String get world_edit_add_secret1 => 'Añadir capítulo secreto';

  @override
  String get world_edit_edit_secret1 => 'Editar capítulo secreto';

  @override
  String get world_edit_chapter_title1 => 'Título del capítulo *';

  @override
  String get world_edit_unlock_condition1 =>
      'Unlock condition (description for server evaluation) *';

  @override
  String get world_edit_secret_content1 => 'Contenido secreto *';

  @override
  String get world_edit_confirm1 => 'Confirmar';

  @override
  String get world_edit_story_opening1 => 'Inicio de la historia *';

  @override
  String get world_edit_first_line1 => 'Primera frase de la historia *';

  @override
  String get world_edit_secret_chapters1 => 'Capítulos secretos';

  @override
  String get world_edit_secret_explain1 =>
      'Secret chapters are stored privately. Publishing the world does not reveal them; players must meet story conditions to unlock them.';

  @override
  String get world_edit_add_secret_max1 => 'Add secret chapter (up to 12)';

  @override
  String get world_edit_publish_settings1 => 'Configuración de publicación';

  @override
  String get world_edit_private_world1 => 'Mundo privado';

  @override
  String get world_edit_private_world_desc1 =>
      'Solo tú puedes jugar y probar; otros jugadores no pueden entrar';

  @override
  String get world_edit_public_world1 => 'Mundo público';

  @override
  String get world_edit_public_world_desc1 =>
      'Otros jugadores pueden entrar y cada uno tiene su propia historia';

  @override
  String get world_edit_create_world1 => 'Crear mundo abierto';

  @override
  String get world_edit_basic_tab1 => 'Configuración básica';

  @override
  String get world_edit_characters_tab1 => 'Personajes del mundo';

  @override
  String get world_edit_story_tab1 => 'Configuración de la historia';

  @override
  String get world_edit_publish_world1 => 'Publicar mundo abierto';

  @override
  String get world_edit_name_required1 => 'Introduce el nombre del personaje';

  @override
  String world_edit_edit_person1(String type) {
    return 'Editar $type';
  }

  @override
  String get world_edit_upload_photo1 => 'Subir foto del personaje (opcional)';

  @override
  String get world_edit_allow_photo1 =>
      'Allow generating other images from this character\'s photo';

  @override
  String get world_edit_allow_photo_explain1 =>
      'Use this character\'s photo as a reference only when appropriate for the story. Chatting and ordinary gifts still work if disabled. Set separately for each character.';

  @override
  String get world_edit_name1 => 'Nombre *';

  @override
  String get world_edit_gender1 => 'Género / identidad de género';

  @override
  String get world_edit_birthday1 => 'Cumpleaños (p. ej., 16 de mayo)';

  @override
  String get world_edit_age1 => 'Edad';

  @override
  String get world_edit_role1 => 'Papel / profesión';

  @override
  String get world_edit_appearance1 => 'Apariencia';

  @override
  String get world_edit_personality1 => 'Personalidad y perfil';

  @override
  String get world_edit_background1 => 'Historia personal';

  @override
  String get world_edit_relationships1 => 'Relaciones con otros personajes';

  @override
  String get world_edit_speech_style1 => 'Forma de hablar / tono';

  @override
  String get world_edit_dialogue_examples1 =>
      'Ejemplos de diálogo (para la IA)';

  @override
  String get world_edit_save_person1 => 'Guardar personaje';

  @override
  String get world_edit_tag_mystery1 => 'Suspense';

  @override
  String get world_edit_tag_horror1 => 'Terror';

  @override
  String get world_edit_tag_romance1 => 'Romance';

  @override
  String get world_edit_tag_modern_fantasy1 => 'Fantasía urbana';

  @override
  String get world_edit_tag_school1 => 'Escuela';

  @override
  String get world_edit_tag_ensemble1 => 'Reparto coral';

  @override
  String get world_edit_tag_adventure1 => 'Aventura';

  @override
  String get world_edit_tag_daily1 => 'Vida cotidiana';

  @override
  String get world_edit_tag_detective1 => 'Misterio';

  @override
  String get world_edit_tag_otherworld1 => 'Otro mundo';

  @override
  String get chooseNpc1 => 'Elige un PNJ';

  @override
  String get chooseInteractionTarget1 => 'Elegir con quién interactuar';

  @override
  String get unnamedCharacter1 => 'Personaje sin nombre';

  @override
  String get chooseTargetFirst1 => 'Primero elige con quién interactuar';

  @override
  String get confirmGift1 => 'Confirmar regalo';

  @override
  String giftConfirmDetail1(String target, String gift, int cost) {
    return 'Enviar $gift a $target cuesta $cost flores. Solo se descuentan cuando la IA responde correctamente.';
  }

  @override
  String get cancel1 => 'Cancelar';

  @override
  String get send1 => 'Enviar';

  @override
  String get sendLocationTitle1 => 'Enviar ubicación (3 flores)';

  @override
  String get customLocation1 => 'Ubicación personalizada';

  @override
  String get confirm1 => 'Confirmar';

  @override
  String get cafe1 => 'Cafetería';

  @override
  String get park1 => 'Parque';

  @override
  String get restaurant1 => 'Restaurante';

  @override
  String get street1 => 'Calle';

  @override
  String get giftHeart1 => 'Corazón';

  @override
  String get giftFlower1 => 'Flor';

  @override
  String get giftSun1 => 'Sol';

  @override
  String get giftConfetti1 => 'Confeti';

  @override
  String get giftCoffee1 => 'Café';

  @override
  String get giftCake1 => 'Pastel';

  @override
  String get interactionPlayTitle1 => 'Interacciones';

  @override
  String interactionTargetLabel1(String target) {
    return 'Interacción con: $target';
  }

  @override
  String get intimateInteraction1 => 'Interacciones cercanas';

  @override
  String get poke1 => 'Dar un toque';

  @override
  String get hug1 => 'Abrazar';

  @override
  String get holdHands1 => 'Tomarse de la mano';

  @override
  String get gifts1 => 'Regalos';

  @override
  String get funActivities1 => 'Actividades divertidas';

  @override
  String get sendLocation1 => 'Enviar ubicación';

  @override
  String get diceDuel1 => 'Duelo de dados';

  @override
  String get world_profile_name_too_long1 =>
      'El nombre del personaje del mundo no puede superar los 40 caracteres. Acórtalo antes de guardar.';

  @override
  String get world_profile_identity_too_long1 =>
      'Los datos del personaje del mundo superan los 2000 caracteres. Redúcelos antes de guardar.';

  @override
  String get world_relationship_live_title1 => 'Relaciones entre personajes';

  @override
  String get world_relationship_live_load_failed1 =>
      'No se pudieron cargar las relaciones. Comprueba los permisos de Firestore.';

  @override
  String get world_relationship_live_no_people1 =>
      'Aún no se han creado personajes en este mundo.';

  @override
  String get world_relationship_live_not_met1 =>
      'Relación actual: Aún no se conocen';

  @override
  String get world_relationship_live_first_meeting1 => 'Primer encuentro';

  @override
  String world_relationship_live_current_relation1(String relation) {
    return 'Relación actual: $relation';
  }

  @override
  String get world_relationship_live_thought_title1 =>
      'Qué piensa actualmente del jugador';

  @override
  String get world_relationship_live_thought_pending1 =>
      'Su impresión se irá formando con futuras interacciones.';

  @override
  String world_scene_full_load_error1(String error) {
    return 'Error al cargar las escenas: $error';
  }

  @override
  String get world_scene_full_delete_title1 => 'Eliminar escena';

  @override
  String world_scene_full_delete_confirm1(String title) {
    return '¿Eliminar «$title»?';
  }

  @override
  String get world_scene_full_cancel1 => 'Cancelar';

  @override
  String get world_scene_full_delete1 => 'Eliminar';

  @override
  String world_scene_full_delete_error1(String error) {
    return 'Error al eliminar la escena: $error';
  }

  @override
  String get world_scene_full_missing_fields1 =>
      'Completa el título y la descripción de la escena.';

  @override
  String world_scene_full_activate_error1(String error) {
    return 'Error al iniciar la escena: $error';
  }

  @override
  String get world_scene_full_end_title1 => 'Finalizar escena';

  @override
  String get world_scene_full_end_confirm1 => '¿Finalizar la escena actual?';

  @override
  String world_scene_full_end_error1(String error) {
    return 'Error al finalizar la escena: $error';
  }

  @override
  String get world_scene_full_unnamed1 => 'Escena sin título';

  @override
  String world_scene_full_opening1(String opening) {
    return 'Inicio: $opening';
  }

  @override
  String get world_scene_full_edit1 => 'Editar';

  @override
  String get world_scene_full_start1 => 'Iniciar escena';

  @override
  String get world_scene_full_creator_empty1 =>
      'Aún no hay escenas del creador';

  @override
  String get world_scene_full_custom_empty1 => 'Aún no has creado escenas';

  @override
  String get world_scene_full_add1 => 'Nueva escena';

  @override
  String get world_scene_full_page_title1 => 'Escenas';

  @override
  String get world_scene_full_creator_tab1 => 'Escenas del creador';

  @override
  String get world_scene_full_custom_tab1 => 'Mis escenas';

  @override
  String world_scene_full_active1(String title) {
    return 'Escena activa: $title';
  }

  @override
  String get world_scene_required1 =>
      'Introduce el título y la descripción de la escena';

  @override
  String get world_scene_title1 => 'Escenas';

  @override
  String get world_scene_beta_notice1 =>
      'Versión beta de escenas: se inician con la IA del chat del mundo. Aún no hay guardado exclusivo ni API oficial de inicio.';

  @override
  String get world_scene_creator_scenes1 => 'Escenas del creador';

  @override
  String get world_scene_no_creator_scenes1 =>
      'No hay escenas del creador disponibles en este mundo';

  @override
  String get world_scene_custom_scenes1 => 'Crear una escena';

  @override
  String get world_scene_name1 => 'Título de la escena';

  @override
  String get world_scene_setup1 =>
      'Contexto, lugar, personajes y situación inicial';

  @override
  String get world_scene_start1 => 'Iniciar escena';

  @override
  String get worldSearchTitle1 => 'Buscar mundos abiertos';

  @override
  String get worldSearchHint1 => 'Buscar mundos, creadores o etiquetas';

  @override
  String get worldSearchClear1 => 'Borrar búsqueda';

  @override
  String get worldSearchEmpty1 => 'No se encontraron mundos abiertos';

  @override
  String get worldSearchTrending1 => 'Mundos populares';

  @override
  String get worldSearchResults1 => 'Resultados de búsqueda';

  @override
  String get worldSearchUnnamed1 => 'Mundo sin nombre';

  @override
  String worldSearchCreator1(String creator) {
    return 'Creador: $creator';
  }

  @override
  String get world_secret_chapters_title1 => 'Capítulos secretos';

  @override
  String get world_secret_chapters_close1 => 'Cerrar';

  @override
  String get world_secret_chapters_read_failed1 =>
      'No se puede leer este capítulo secreto ahora';

  @override
  String get world_secret_chapters_retry1 =>
      'Error al cargar. Toca para reintentar';

  @override
  String get world_secret_chapters_empty1 =>
      'El creador aún no ha añadido capítulos secretos';

  @override
  String world_secret_chapters_locked_chapter1(String number) {
    return 'Capítulo $number · ???';
  }

  @override
  String get world_secret_chapters_unlocked1 => 'Desbloqueado · Toca para leer';

  @override
  String get world_secret_chapters_locked1 =>
      'Bloqueado · Sigue explorando la historia';

  @override
  String world_timeline_load_failed1(String error) {
    return 'No se pudo cargar el resumen: $error';
  }

  @override
  String get world_timeline_edit_summary1 => 'Editar resumen de la historia';

  @override
  String get world_timeline_cancel1 => 'Cancelar';

  @override
  String get world_timeline_save1 => 'Guardar';

  @override
  String world_timeline_save_failed1(String error) {
    return 'Error al guardar: $error';
  }

  @override
  String get world_timeline_delete_summary1 => 'Eliminar resumen';

  @override
  String get world_timeline_delete_confirm1 =>
      '¿Eliminar esta entrada de la historia?';

  @override
  String get world_timeline_delete1 => 'Eliminar';

  @override
  String world_timeline_delete_failed1(String error) {
    return 'Error al eliminar: $error';
  }

  @override
  String get world_timeline_our_story1 => 'Nuestra historia';

  @override
  String get world_timeline_retry1 => 'Reintentar';

  @override
  String get world_timeline_empty1 =>
      'La historia sigue desarrollándose. Aparecerán nuevos recuerdos a medida que avances.';

  @override
  String get world_timeline_recent1 => 'Entrada reciente';

  @override
  String get world_timeline_edit1 => 'Editar';

  @override
  String get echo_login_to_post1 => 'Inicia sesión para dejar un eco temporal';

  @override
  String get echo_limit1 =>
      'Cada jugador puede dejar hasta 3 ecos en el mismo mundo abierto';

  @override
  String get echo_count_fail1 =>
      'No se puede comprobar el número de ecos. Inténtalo más tarde.';

  @override
  String get echo_compose_title1 => 'Dejar un eco temporal';

  @override
  String get echo_compose_desc1 =>
      'Elige una tarjeta y escribe algo que quieras dejar.';

  @override
  String get echo_compose_hint1 => '¿Qué te gustaría decir en este mundo?';

  @override
  String get echo_send1 => 'Publicar eco';

  @override
  String get echo_player1 => 'Jugador';

  @override
  String get echo_sent1 => 'Tu eco temporal se ha publicado';

  @override
  String get echo_post_fail1 =>
      'No se pudo publicar. Comprueba los permisos y la conexión.';

  @override
  String get echo_login1 => 'Inicia sesión';

  @override
  String get echo_like_fail1 => 'No se pudo dar Me gusta';

  @override
  String get echo_delete_title1 => '¿Eliminar este eco temporal?';

  @override
  String get echo_delete_warning1 => 'Esta acción no se puede deshacer.';

  @override
  String get echo_cancel1 => 'Cancelar';

  @override
  String get echo_delete1 => 'Eliminar';

  @override
  String get echo_deleted1 => 'Eco temporal eliminado';

  @override
  String get echo_delete_fail1 => 'No se pudo eliminar';

  @override
  String get echo_reason_inappropriate1 => 'Contenido inapropiado';

  @override
  String get echo_reason_harassment1 => 'Acoso o agresión';

  @override
  String get echo_reason_spam1 => 'Spam';

  @override
  String get echo_reason_other1 => 'Otro';

  @override
  String get echo_report_title1 => 'Denunciar eco temporal';

  @override
  String get echo_already_reported1 => 'Ya has denunciado este eco';

  @override
  String get echo_report_received1 => 'Denuncia recibida';

  @override
  String get echo_report_fail1 => 'No se pudo denunciar';

  @override
  String get echo_options1 => 'Opciones del eco';

  @override
  String get echo_delete_option1 => 'Eliminar eco';

  @override
  String get echo_report_option1 => 'Denunciar eco';

  @override
  String get echo_wall_title1 => 'Ecos temporales';

  @override
  String get echo_add1 => 'Dejar un eco';

  @override
  String get echo_load_fail1 =>
      'No se pueden cargar los ecos. Comprueba los permisos de Firestore.';

  @override
  String get echo_empty1 => 'Aún no hay ecos. Deja la primera historia.';

  @override
  String get store_pack_30_name1 => 'Paquete Primer Encuentro';

  @override
  String get store_pack_70_name1 => 'Paquete Coqueteo';

  @override
  String get store_pack_120_name1 => 'Paquete Latidos';

  @override
  String get store_pack_190_name1 => 'Paquete Amor Apasionado';

  @override
  String get store_pack_250_name1 => 'Paquete Alma Gemela';

  @override
  String get store_pack_330_name1 => 'Paquete Devoción';

  @override
  String get store_pack_450_name1 => 'Paquete Confianza';

  @override
  String get store_pack_520_name1 => 'Paquete Te Amo';

  @override
  String get store_pack_690_name1 => 'Paquete Luna de Miel';

  @override
  String get store_pack_720_name1 => 'Paquete Promesa';

  @override
  String get store_pack_750_name1 => 'Paquete Juntos';

  @override
  String get store_pack_830_name1 => 'Paquete Amor Profundo';

  @override
  String get store_pack_990_name1 => 'Paquete Amor Duradero';

  @override
  String get store_pack_1050_name1 => 'Paquete Mi Único Amor';

  @override
  String get store_pack_1290_name1 => 'Paquete Amor Verdadero';

  @override
  String get store_pack_1314_name1 => 'Paquete Para Toda la Vida';

  @override
  String get store_pack_1930_name1 => 'Paquete Juramento';

  @override
  String get store_pack_2990_name1 => 'Paquete Amantes Eternos';

  @override
  String get characterEditWorldLore =>
      'Ambientación del mundo (configuración interna)';

  @override
  String get characterEditWorldLoreDescription =>
      'Trasfondo, reglas, lugares y acontecimientos del mundo para la interpretación de la IA. No se muestra en la ficha del personaje.';

  @override
  String get characterEditWorldLoreHint =>
      'Ej.: trasfondo del mundo, facciones y organizaciones, reglas especiales, acontecimientos importantes…';

  @override
  String get shop_monthly_v2_name => 'Pacto Lunar';

  @override
  String get shop_monthly_v2_renewal =>
      'Válido durante 30 días. Renovación manual, sin cargos automáticos.';

  @override
  String get monthly_v2_daily_title => 'Regalo diario';

  @override
  String get monthly_v2_daily_desc =>
      'Reclama 30 flores cada día en el Diario de latidos durante los 30 días de vigencia.';

  @override
  String get monthly_v2_topup_title => 'Ventaja de recarga';

  @override
  String get monthly_v2_topup_desc =>
      'Recibe un 5 % extra en cada paquete de flores durante la vigencia, sin límite de compras. Se acumula con el bono de primera compra de cada paquete.';

  @override
  String get monthly_v2_collection_title => 'Colección exclusiva';

  @override
  String get monthly_v2_collection_desc =>
      'Un marco de avatar, 8 pegatinas y un fondo de chat. Recógelos en el buzón para conservarlos para siempre. Cada conjunto se reclama una sola vez.';

  @override
  String get monthly_v2_badge_title => 'Insignia del Pacto Lunar';

  @override
  String get monthly_v2_badge_desc =>
      'Visible mientras el pase esté activo. Se oculta al caducar.';

  @override
  String get monthly_v2_max_total =>
      'Hasta 1.150 flores si reclamas todos los días';

  @override
  String get shop_v2_preview =>
      'Vista de prueba del 1 de diciembre · Usa el pago de prueba de la plataforma';

  @override
  String shop_first_bonus_percent(int percent) {
    return '1.ª compra +$percent%';
  }

  @override
  String shop_member_bonus_percent(int percent) {
    return 'Miembro +$percent%';
  }

  @override
  String get monthly_v2_task_locked =>
      'Activa el Pacto Lunar para desbloquear esta tarea.';

  @override
  String get heartbeat_tasks_load_failed =>
      'No se pudieron cargar las tareas. Vuelve atrás e inténtalo de nuevo.';

  @override
  String get passGuideV2Title => '¿Para quién es el pase?';

  @override
  String get passGuideV2Content =>
      'Si conversas cada día, recargas con frecuencia o te gusta coleccionar, el pase te ayuda a organizar tu presupuesto de chat. Si te bastan las recompensas gratuitas, no necesitas comprarlo.';

  @override
  String get monthly_v2_collection_claim =>
      'Recoge tu colección exclusiva en el buzón.';

  @override
  String reward_claim_named(String name) {
    return 'Recibido: $name';
  }

  @override
  String get comment_photo_reload => 'Volver a cargar';

  @override
  String get limited_memory_permission =>
      'No se puede generar este recuerdo ahora. Comprueba los requisitos del evento y del personaje.';

  @override
  String get limited_memory_conditions =>
      'El evento, el coste o el saldo de flores pueden haber cambiado. Comprueba e inténtalo de nuevo.';

  @override
  String get limited_memory_data_changed =>
      'Los datos han cambiado. Revisa la imagen del personaje y los ajustes del evento.';

  @override
  String get limited_memory_status_unknown =>
      'No se puede confirmar el resultado. Consulta el estado de nuevo.';

  @override
  String get limited_memory_refunded =>
      'La última generación falló. El reembolso se ha completado.';

  @override
  String get limited_memory_generate_again => 'Generar otro recuerdo exclusivo';

  @override
  String get limited_memory_generate => 'Generar recuerdo exclusivo';

  @override
  String limited_memory_confirm_cost(int cost) {
    return 'Costará $cost flores. Cada tarjeta puede ser distinta. No se sobrescribirán las guardadas; los fallos se reembolsan automáticamente. ¿Generar?';
  }

  @override
  String get limited_memory_confirm_generate => 'Confirmar generación';

  @override
  String get limited_memory_pending_short =>
      'Ya hay un recuerdo en proceso. Consulta más tarde.';

  @override
  String get limited_memory_weaving => 'Tejiendo tu recuerdo especial…';

  @override
  String limited_memory_count(int count) {
    return 'Recuerdos exclusivos guardados: $count';
  }

  @override
  String get limited_memory_latest => 'Ver último recuerdo';

  @override
  String get limited_memory_all_collection => 'Ver toda la colección';

  @override
  String get limited_memory_pending =>
      'Ya hay un recuerdo en proceso en tu cuenta. Consulta más tarde. No pagues dos veces.';

  @override
  String get limited_memory_refresh => 'Volver a consultar el estado';

  @override
  String get limited_memory_reference =>
      'Elige una imagen de referencia del personaje';

  @override
  String get limited_memory_no_image =>
      'Este personaje no tiene imágenes disponibles.';

  @override
  String limited_memory_cost(int cost) {
    return 'Por generación: $cost flores';
  }

  @override
  String limited_memory_generate_again_cost(int cost) {
    return 'Generar otra vez · $cost flores';
  }

  @override
  String limited_memory_generate_cost(int cost) {
    return 'Generar recuerdo exclusivo · $cost flores';
  }

  @override
  String get limited_memory_regenerate_note =>
      'Puedes generar de nuevo durante el evento o eliminar tarjetas de tu colección.';

  @override
  String get limited_memory_unavailable =>
      'No se puede generar en este evento o capítulo. Puedes ver lo ya guardado.';

  @override
  String get limited_memory_image_retry =>
      'Imagen no disponible. Reintenta desde tu colección.';

  @override
  String get limited_memory_saved =>
      'Guardado permanentemente en tu archivo Shiguang';

  @override
  String get limited_memory_view_collection => 'Ver colección';

  @override
  String get limited_memory_delete_title => '¿Eliminar recuerdo exclusivo?';

  @override
  String get limited_memory_delete_notice =>
      'La eliminación es irreversible y no se devolverán las flores gastadas. Puedes pagar para generar de nuevo durante el evento. Las demás colecciones no se ven afectadas.';

  @override
  String get limited_memory_delete => 'Eliminar recuerdo exclusivo';

  @override
  String get role_agreement_call_loading => 'Llamada del personaje · Cargando…';

  @override
  String get role_agreement_call_decline => 'Rechazar';

  @override
  String get role_agreement_call_answer => 'Contestar';

  @override
  String get role_agreement_call_connecting => 'Conectando…';

  @override
  String get role_agreement_call_title =>
      'Cita Shiguang · Llamada del personaje';

  @override
  String get role_agreement_call_ringing => 'Te está llamando…';

  @override
  String get role_agreement_call_cost => 'Se cobrarán 20 flores al conectar';

  @override
  String role_agreement_call_decline_error(String error) {
    return 'No se pudo rechazar: $error';
  }

  @override
  String role_agreement_call_answer_error(String error) {
    return 'No se pudo contestar: $error';
  }

  @override
  String role_agreement_call_open_error(String error) {
    return 'No se pudo abrir la llamada programada: $error';
  }

  @override
  String get role_agreement_call_missing =>
      'No se encontró la llamada programada. Crea la cita de nuevo.';

  @override
  String get role_agreement_call_unavailable =>
      'No se puede contestar ahora. Inténtalo más tarde.';

  @override
  String get role_agreement_call_already_answered =>
      'Esta llamada ya fue contestada.';

  @override
  String get role_agreement_call_closed =>
      'La pantalla de llamada se ha cerrado';

  @override
  String get role_agreement_missing => 'No se encontró la cita del personaje';

  @override
  String get role_agreement_call_ended_or_early =>
      'La llamada programada terminó o aún no es la hora';

  @override
  String get role_agreement_call_character_missing =>
      'No se encontró al personaje que llama';

  @override
  String get role_agreement_modify_confirm => '¿Cambiar cita Shiguang?';

  @override
  String role_agreement_original_time(String time) {
    return 'Original: $time';
  }

  @override
  String role_agreement_new_time(String time) {
    return 'Cambiar a: $time';
  }

  @override
  String get role_agreement_keep_call =>
      'Mantener el método de llamada original';

  @override
  String get role_agreement_keep_notification =>
      'Mantener el recordatorio gratuito original';

  @override
  String get role_agreement_modify_note =>
      'Hasta confirmar, la cita original no cambia ni se crea otra llamada.';

  @override
  String get role_agreement_keep_original => 'Mantener cita original';

  @override
  String get role_agreement_future_time => 'Elige una fecha y hora futuras';

  @override
  String role_agreement_modify_error(String error) {
    return 'Error al cambiar. Cita original sin cambios: $error';
  }

  @override
  String get role_agreement_updating => 'Actualizando…';

  @override
  String get role_agreement_create => '¿Crear cita Shiguang?';

  @override
  String get role_agreement_confirm_datetime => 'Confirma la fecha y la hora';

  @override
  String get role_agreement_free_notification =>
      'Recordatorio del personaje (gratis)';

  @override
  String get role_agreement_paid_call =>
      'Llamada del personaje (20 flores al contestar)';

  @override
  String get role_agreement_schedule_note =>
      'Se programará un aviso tras confirmar. Solo se cobrarán 20 flores si confirmas contestar la llamada.';

  @override
  String role_agreement_save_error(String error) {
    return 'No se pudo guardar la cita: $error';
  }

  @override
  String get role_agreement_confirm => 'Confirmar cita';

  @override
  String get role_agreement_modified =>
      'Cita actualizada. No se avisará a la hora original.';

  @override
  String get role_agreement_created =>
      '¡Cita creada! Consulta Citas del personaje en sus notas.';

  @override
  String get role_agreement_dnd_on => 'No molestar activado (23:00–08:00)';

  @override
  String get role_agreement_dnd_settings => 'Ajustes de no molestar';

  @override
  String get role_agreement_dnd_title => 'No molestar para citas';

  @override
  String get role_agreement_dnd_disable_note =>
      'No molestar está activo de 23:00 a 08:00. Las citas de ese horario no envían avisos ni llamadas y no se recuperan después. ¿Desactivarlo?';

  @override
  String get role_agreement_dnd_enable_note =>
      '¿Activar no molestar de 23:00 a 08:00? Las citas se marcarán como no enviadas y las llamadas no se repetirán.';

  @override
  String get role_agreement_dnd_disable => 'Desactivar no molestar';

  @override
  String get role_agreement_dnd_enable => 'Activar no molestar';

  @override
  String role_agreement_dnd_error(String error) {
    return 'No se pudo cambiar no molestar: $error';
  }

  @override
  String get role_agreement_cancel_title => '¿Cancelar cita del personaje?';

  @override
  String get role_agreement_cancel_note =>
      'Tras cancelar, la cita ya no se realizará.';

  @override
  String get role_agreement_confirm_cancel => 'Confirmar cancelación';

  @override
  String get role_agreement_cancelled => 'Cita del personaje cancelada';

  @override
  String get role_agreement_cannot_edit =>
      'La cita ya comenzó o no se puede modificar';

  @override
  String get role_agreement_chat_missing =>
      'No se encontró la información del chat de la cita';

  @override
  String get role_agreement_edit => 'Editar cita del personaje';

  @override
  String get role_agreement_edit_datetime => 'Toca para cambiar fecha y hora';

  @override
  String get role_agreement_keep_time => 'Mantener hora original';

  @override
  String get role_agreement_time_updated => 'Hora de la cita actualizada';

  @override
  String get role_agreement_delete_title => '¿Eliminar cita del personaje?';

  @override
  String get role_agreement_delete_note =>
      'También se cancelarán los avisos pendientes. No se puede deshacer.';

  @override
  String get role_agreement_deleted => 'Cita del personaje eliminada';

  @override
  String get role_agreement_sign_in =>
      'Inicia sesión para ver las citas del personaje';

  @override
  String role_agreement_load_error(String error) {
    return 'No se pudieron cargar las citas: $error';
  }

  @override
  String get role_agreement_empty => 'Aún no hay citas del personaje';

  @override
  String get role_agreement_empty_note =>
      'Acuerda y confirma una hora de aviso en el chat casual del personaje. La cita aparecerá aquí.';

  @override
  String get role_agreement_incoming => 'Llamada del personaje';

  @override
  String get role_agreement_reminder => 'Recordatorio por mensaje';

  @override
  String get role_agreement_no_content => 'Sin detalles de la cita';

  @override
  String get role_agreement_charge_note =>
      'Confirma el cargo de 20 flores antes de contestar; si no contestas, no se cobra.';

  @override
  String get role_agreement_time_pending => 'Hora pendiente de confirmación';

  @override
  String get role_agreement_status_scheduled => 'Programada';

  @override
  String get role_agreement_status_pending => 'Aviso pendiente de activación';

  @override
  String get role_agreement_status_missed => 'Perdida';

  @override
  String get role_agreement_status_ringing => 'Esperando respuesta';

  @override
  String get role_agreement_status_accepted => 'En llamada';

  @override
  String get role_agreement_status_refunded =>
      'Conexión fallida (flores devueltas)';

  @override
  String get role_agreement_status_delivery_failed =>
      'No se pudo enviar el aviso';

  @override
  String get role_agreement_status_dnd => 'No enviada por no molestar';

  @override
  String role_agreement_status_unknown(String status) {
    return 'Estado: $status';
  }

  @override
  String get role_agreement_status_completed => 'Completado';

  @override
  String get role_agreement_status_cancelled => 'Cancelado';

  @override
  String get ui_sign_in_again =>
      'Vuelve a iniciar sesión e inténtalo de nuevo.';

  @override
  String world_regenerate_insufficient(int price) {
    return 'Flores insuficientes. Regenerar cuesta $price flores.';
  }

  @override
  String world_regenerate_paid_confirm(int price) {
    return 'Has usado las 3 regeneraciones gratuitas de hoy. El modo original cuesta $price flores. ¿Continuar?';
  }

  @override
  String world_mode_cost_success(int price) {
    return '$price flores por respuesta correcta';
  }

  @override
  String get world_photo_unavailable =>
      'La IA del mundo aún no admite subir ni reconocer fotos. No se enviarán ni se cobrarán flores hasta que la API multimedia esté lista.';

  @override
  String world_character_state(String name) {
    return '$name · Estado del personaje';
  }

  @override
  String world_delete_segment_confirm(String speaker) {
    return '¿Eliminar solo este fragmento de «$speaker»? Los demás personajes y la narración se conservarán. No se puede deshacer.';
  }

  @override
  String world_delete_selected_confirm(int count) {
    return '¿Eliminar los $count fragmentos seleccionados? Los personajes y la narración no seleccionados se conservarán. Es irreversible.';
  }

  @override
  String world_screenshot_title(String name) {
    return 'Momentos especiales con $name';
  }

  @override
  String world_selected_count(int count) {
    return '$count fragmentos seleccionados (toca para añadir)';
  }

  @override
  String get world_regenerate_tooltip =>
      'Regenerar (3 veces gratis al día, luego según modo)';

  @override
  String get world_continue_tooltip =>
      'Continuar respuesta (según el modo actual)';

  @override
  String world_retry_after_back(String error) {
    return '$error\nVuelve atrás e inténtalo de nuevo.';
  }

  @override
  String get world_brand_footer => 'Lianlian Shiguang · Mundo abierto';

  @override
  String get activity_daily_checkin => 'Registro diario del evento';

  @override
  String get activity_daily_note =>
      'Regístrate a diario para obtener recompensas (se reinicia a las 00:00, hora de Taiwán).';

  @override
  String activity_checkin_success(int amount, String reward) {
    return '¡Registro correcto! Has recibido $amount $reward.';
  }

  @override
  String get activity_checkin_failed =>
      'Error de registro. Inténtalo más tarde.';

  @override
  String get activity_checkin_closed =>
      'El registro del evento no está disponible ahora';

  @override
  String get activity_checkin_login =>
      'Inicia sesión para reclamar recompensas de registro';

  @override
  String get activity_checkin_load_failed =>
      'No se pudo cargar el historial de registros';

  @override
  String activity_today_reward(String reward) {
    return 'Recompensa de hoy: $reward';
  }

  @override
  String activity_checkin_days(int days) {
    return 'Días de registro acumulados: $days';
  }

  @override
  String get activity_checkin_claim => 'Reclamar recompensa de hoy';

  @override
  String get creator_monthly_combined_note =>
      'Publica 3 personajes o mundos en total para recibir 300 flores.';

  @override
  String creator_monthly_breakdown(int characters, int worlds) {
    return 'Personajes públicos: $characters · Mundos públicos: $worlds';
  }

  @override
  String creator_monthly_progress(int count) {
    return 'Obras públicas del mes: $count / 3';
  }

  @override
  String get creator_monthly_claim => 'Reclamar 300 flores';

  @override
  String get creator_monthly_count_rule =>
      'Se suman personajes y mundos públicos. Cada obra cuenta una vez; se excluyen las privadas o no publicadas.';

  @override
  String get creator_monthly_verify_note =>
      'Tras completar 3 obras públicas, reclama 300 flores; el servidor verifica el estado de la recompensa.';

  @override
  String get role_agreement_tab_memo => 'Mis notas';

  @override
  String get role_agreement_tab_appointments => 'Citas del personaje';

  @override
  String get role_agreement_notice_call =>
      'Cita Shiguang · Llamada del personaje';

  @override
  String get role_agreement_notice_reminder => 'Recordatorio de cita Shiguang';

  @override
  String get role_agreement_notice_due => 'Ha llegado la hora de tu cita';

  @override
  String get role_agreement_notice_view_call => 'Ver llamada';

  @override
  String get role_agreement_notice_view_reminder => 'Ver recordatorio';

  @override
  String creator_monthly_remaining(int count) {
    return 'Faltan $count obras públicas';
  }

  @override
  String get limited_memory_character_partial_failure =>
      'No se cargaron algunos personajes. Desliza hacia abajo para actualizar.';

  @override
  String get limited_memory_character_prompt =>
      'Elige un personaje con el que hayas hablado para crear un recuerdo especial del evento.';

  @override
  String limited_memory_character_searching(int checked, int total) {
    return 'Buscando personajes con los que hablaste… $checked / $total';
  }

  @override
  String get limited_memory_character_public_chatted =>
      'Personajes públicos con los que hablaste';

  @override
  String get limited_memory_character_chat_first =>
      'Habla primero con un personaje que te guste y luego crea un recuerdo exclusivo.';

  @override
  String get limited_memory_character_chatted =>
      'Personajes con los que hablaste';

  @override
  String get social_promotion_invite_title => '¡Tu obra ya está publicada!';

  @override
  String get social_promotion_invite_body =>
      '¿Quieres que más jugadores conozcan tu obra? ¡Podemos promocionarla gratis!';

  @override
  String get social_promotion_invite_later => 'Quizá más tarde';

  @override
  String get social_promotion_invite_accept => 'Solicitar promoción';

  @override
  String get social_promotion_unsupported_format =>
      'Formato no compatible. Elige JPG, PNG, WEBP, MP4 o MOV.';

  @override
  String get social_promotion_media_limit =>
      'Imágenes: máx. 10 MB; vídeos: máx. 50 MB.';

  @override
  String get social_promotion_media_size_invalid =>
      'El tamaño del archivo no cumple los límites.';

  @override
  String get social_promotion_incomplete =>
      'Completa el texto, el archivo, el nombre y el ID de creador, y acepta la autorización.';

  @override
  String get social_promotion_submitted =>
      '¡Solicitud de promoción enviada! Gracias por crear.';

  @override
  String get social_promotion_title => 'Programa de promoción oficial';

  @override
  String get social_promotion_hero_title =>
      'Que más personas descubran tu obra';

  @override
  String get social_promotion_hero_subtitle =>
      'Toda creación merece ser vista.';

  @override
  String get social_promotion_intro =>
      '¡Gracias por crear una historia única en Lianlian Shiguang! Si deseas promoción oficial gratuita, envía un texto y un archivo multimedia. Añadiremos automáticamente tu nombre e ID de creador al final.';

  @override
  String get social_promotion_no_works =>
      'No tienes obras públicas aptas. Publica primero un personaje o mundo.';

  @override
  String get social_promotion_work => 'Obra que se promocionará';

  @override
  String get social_promotion_world => 'Mundo';

  @override
  String get social_promotion_published => 'Promoción completada';

  @override
  String get social_promotion_pending => 'Enviada · Pendiente de revisión';

  @override
  String get social_promotion_return_reason => 'Motivo de devolución: ';

  @override
  String get social_promotion_incomplete_previous =>
      'Tu solicitud anterior quedó incompleta. Selecciona el archivo de nuevo y envíala.';

  @override
  String get social_promotion_caption => 'Texto promocional';

  @override
  String get social_promotion_caption_hint =>
      'Presenta tu personaje o mundo a otros jugadores.';

  @override
  String get social_promotion_not_set => 'Sin configurar';

  @override
  String get social_promotion_creator_id => 'ID de creador';

  @override
  String get social_promotion_appended =>
      'Se añadirá automáticamente al final del texto; no hace falta repetirlo.';

  @override
  String get social_promotion_identity_required =>
      'Configura primero tu apodo e ID de jugador en el perfil.';

  @override
  String get social_promotion_media => 'Material promocional';

  @override
  String get social_promotion_video => 'Vídeo';

  @override
  String get social_promotion_image => 'Imagen';

  @override
  String get social_promotion_preview => 'Vista previa del archivo';

  @override
  String get social_promotion_preview_unavailable =>
      'Este dispositivo no puede mostrar la vista previa, pero puedes subir el archivo original.';

  @override
  String get social_promotion_preview_original => 'Ver original';

  @override
  String get social_promotion_upload => 'Subir una imagen o un vídeo';

  @override
  String get social_promotion_replace => 'Cambiar archivo';

  @override
  String get social_promotion_format_limits =>
      'JPG / PNG / WEBP: 10 MB · MP4 / MOV: 50 MB';

  @override
  String get social_promotion_media_use => 'Cómo usamos tu material';

  @override
  String get social_promotion_images_use =>
      'Imágenes: añadiremos el título del juego Lianlian Shiguang, el anuncio del nuevo personaje o mundo y tu nombre de creador.';

  @override
  String get social_promotion_videos_use =>
      'Vídeos: conservaremos tu obra original sin cambios. El material se utilizará para promoción en Instagram y Threads oficiales.';

  @override
  String get social_promotion_consent =>
      'Confirmo que tengo los derechos de uso del material y autorizo al equipo oficial a utilizar el texto y el archivo enviados para la promoción en redes sociales descrita arriba.';

  @override
  String get social_promotion_sending => 'Enviando… No salgas de esta página';

  @override
  String get social_promotion_submit => 'Enviar solicitud de promoción';

  @override
  String get social_promotion_footer =>
      'Gratis · Voluntaria · Publicación tras revisión oficial';

  @override
  String get social_promotion_studio_entry =>
      'Solicitar promoción oficial gratuita';

  @override
  String social_promotion_load_failed(String error) {
    return 'No se pudieron cargar las obras: $error';
  }

  @override
  String social_promotion_status_failed(String error) {
    return 'No se pudo cargar el estado de la solicitud: $error';
  }

  @override
  String social_promotion_select_failed(String error) {
    return 'No se pudo seleccionar el archivo: $error';
  }

  @override
  String social_promotion_submit_failed(String error) {
    return 'No se pudo completar la solicitud: $error';
  }

  @override
  String get social_promotion_file_type => 'Imagen / vídeo';

  @override
  String get world_secret_required_field => 'Este campo es obligatorio';

  @override
  String get world_secret_editor_explanation =>
      'Escribe el contenido del capítulo secreto. La IA lo compara primero con los hechos ya ocurridos en la historia. Puedes añadir una condición alternativa de desbloqueo para que se evalúe si no se cumple el criterio del texto. Ambos requieren pruebas reales de la historia.';

  @override
  String get world_secret_backup_condition =>
      'Condición alternativa de desbloqueo (opcional)';

  @override
  String get world_secret_condition_hint =>
      'Solo se desbloquea cuando la historia cumple realmente la condición; no basta con números o palabras clave.';

  @override
  String get world_secret_locked_toast => 'Aún no está desbloqueado';

  @override
  String get world_secret_untitled => 'Capítulo sin título';

  @override
  String world_secret_chapter_label(String number, String title) {
    return 'Capítulo $number · $title';
  }

  @override
  String world_secret_unlock_count(int unlocked, int total) {
    return 'Desbloqueados: $unlocked / $total';
  }

  @override
  String get call_realtime_status => 'Llamada en curso';

  @override
  String call_realtime_speaking(String name) {
    return '$name está hablando';
  }

  @override
  String call_realtime_unavailable(String name) {
    return '$name no puede responder ahora.';
  }

  @override
  String get role_agreement_no_reschedule_target =>
      'No hay citas futuras que editar. Crea una primero.';

  @override
  String get role_agreement_multiple_reschedule_targets =>
      'Hay varias citas. Elige la que quieras editar en la lista.';

  @override
  String get role_agreement_reschedule_time_unknown =>
      'No se pudo determinar la nueva hora automáticamente. Selecciona la fecha y la hora en la siguiente ventana.';

  @override
  String get role_agreement_lookup_failed =>
      'No se pudieron cargar las citas. Inténtalo más tarde.';

  @override
  String get mail_reward_limited_frame => 'Marco de avatar exclusivo';

  @override
  String get mail_reward_limited_sticker => 'Pegatina exclusiva';

  @override
  String get character_public_intro_description =>
      'Se muestra en la ficha pública del personaje. Escribe una presentación para los jugadores.';

  @override
  String get character_public_intro_hint =>
      'Presenta el trasfondo, la historia y lo que los jugadores deban saber…';

  @override
  String get desktop_chat_select_room => '¡Elige un chat!';

  @override
  String get world_new_story_failed =>
      'No se pudo iniciar una historia nueva. Inténtalo de nuevo.';

  @override
  String creator_support_case_load_error(String error) {
    return 'No se pudieron cargar las solicitudes de creadores: $error';
  }

  @override
  String get legal_web_document_hint =>
      'Abre el documento oficial en una pestaña nueva para leerlo completo.';

  @override
  String get legal_web_open_document => 'Abrir documento oficial';

  @override
  String get sharedWorkUnavailable =>
      'No se puede abrir esta obra. Puede que ya no esté publicada o que haya un problema de conexión.';

  @override
  String get sharedWorkCopyLink => 'Copiar enlace';

  @override
  String get sharedWorkCopied => 'Enlace de la obra copiado';

  @override
  String get sharedWorkCopyFailed => 'No se pudo copiar el enlace';

  @override
  String get sharedWorkSignIn => '¡Inicia sesión para comenzar tu historia!';

  @override
  String get sharedWorkEnterWorld => 'Entrar al mundo';

  @override
  String get statusMasterLabelText => 'Activar barra de estado';

  @override
  String get statusMasterDescriptionText =>
      'Incluye la barra de estado personalizada del creador. La historia continúa aunque esté oculta.';

  @override
  String get worldModeSyncFailed =>
      'El modo se guardó en este dispositivo, pero falló la sincronización entre dispositivos. Vuelve a conectarte y selecciónalo de nuevo.';

  @override
  String get worldReplyUnconfirmed => 'Esta respuesta aún no se ha confirmado.';

  @override
  String get worldReplyRetrySame =>
      'La nueva respuesta aún no se ha confirmado. Reintenta la misma solicitud para evitar cargos duplicados de flores.';

  @override
  String get worldRoomMismatch =>
      'Los datos de la sala no coinciden. Se detuvo la carga para evitar mostrar otra historia. Inténtalo más tarde.';

  @override
  String get worldResetWait =>
      'Espera a que termine la respuesta actual antes de reiniciar la memoria.';

  @override
  String get worldResetFailed =>
      'No se pudo reiniciar la memoria. Inténtalo más tarde.';

  @override
  String get worldStatusSaveFailed =>
      'No se pudo guardar la configuración de la barra de estado. Inténtalo más tarde.';

  @override
  String get worldProfileSynced =>
      'Tu perfil del mundo se ha sincronizado y se usará en la próxima conversación con la IA.';

  @override
  String get sharedWorkStoryBegins => 'Tu historia comienza aquí.';

  @override
  String get sharedWorkOpenApp => 'Abrir la app de Lianlian Shiguang';

  @override
  String get sharedWorkAndroidHint =>
      'Abre la obra en la app instalada o instálala desde Google Play.';

  @override
  String get sharedWorkGooglePlay => 'Abrir Google Play';

  @override
  String get sharedWorkDownloadApp => 'Descargar la app de Lianlian Shiguang';

  @override
  String get sharedWorkReadFailed =>
      'No se puede cargar la obra ahora. Inténtalo más tarde.';

  @override
  String get memoryRoomNotCreated =>
      'La sala de chat aún no se ha creado. No se pueden cargar los recuerdos.';

  @override
  String get memoryRoomOwnerMismatch =>
      'La sala de chat no coincide con el jugador o personaje actual. No se pueden cargar los recuerdos.';

  @override
  String get memoryProfileSyncing =>
      'Tu perfil Shiguang se está sincronizando. Vuelve a la sala de chat y abre esta página de nuevo.';

  @override
  String get memoryProfileNotBound =>
      'No hay un perfil Shiguang vinculado a esta sala. No se puede verificar el alcance de los recuerdos.';

  @override
  String get memoryProfileUnverified =>
      'No se puede verificar el perfil Shiguang actual. Vuelve a la sala de chat y selecciónalo de nuevo.';

  @override
  String worldFeaturePreviewNotice(String feature) {
    return '$feature aún no está conectado al servidor. Esta es una vista previa de la interfaz de chat.';
  }

  @override
  String get worldSceneSendDraftFirst =>
      'Envía el mensaje que estás escribiendo antes de iniciar una escena.';

  @override
  String worldDialogueSegmentsDeleted(int count) {
    return 'Se eliminaron $count segmentos de diálogo.';
  }

  @override
  String worldScreenshotContinued(String name) {
    return '$name (cont.)';
  }

  @override
  String get worldScreenshotNoDialogue => 'No hay diálogos para exportar.';

  @override
  String get worldScreenshotTooLong =>
      'El diálogo seleccionado es demasiado largo. Selecciona menos segmentos y vuelve a capturar la pantalla.';

  @override
  String get worldScreenshotEncodeFailed =>
      'No se pudo codificar la captura de pantalla larga.';

  @override
  String worldScreenshotShareFailed(String error) {
    return 'No se pudo compartir la captura de pantalla: $error';
  }

  @override
  String get creator_unique_players_v1 => 'Jugadores únicos';

  @override
  String get creator_unique_players_scope_v1 =>
      'Cuenta las cuentas distintas con chats exitosos desde el inicio del registro, sin incluir al creador ni datos anteriores.';

  @override
  String get creator_scene_background_label =>
      'Trasfondo de la historia (opcional)';

  @override
  String get creator_scene_background_hint =>
      'Describe la línea temporal, antecedentes, sucesos, relaciones y pistas de esta escena.';

  @override
  String get creator_scene_background_note =>
      'Solo para edición del creador y uso de la IA; no se muestra directamente al jugador. La historia puede revelar detalles: no incluyas datos personales reales ni información confidencial.';

  @override
  String get creator_scene_background_retry =>
      'No se pudo cargar el trasfondo. Reintentar.';

  @override
  String get creator_scene_background_too_long => 'Máximo 6.000 caracteres.';

  @override
  String get shiguang_guide_title => 'Guía Shiguang';

  @override
  String get shiguang_guide_view => 'Ver guía';

  @override
  String get shiguang_guide_skip => 'Omitir';

  @override
  String get shiguang_guide_back => 'Atrás';

  @override
  String get shiguang_guide_next => 'Siguiente';

  @override
  String get shiguang_guide_done => 'Listo';

  @override
  String get shiguang_guide_library_intro =>
      'Elige una función para volver a ver su guía sin borrar tu progreso.';

  @override
  String shiguang_guide_step_count(int count) {
    return '$count pasos';
  }

  @override
  String get shiguang_guide_notice_title => '¡Ya está aquí la guía Shiguang!';

  @override
  String get shiguang_guide_notice_body =>
      'Consulta las guías de cada función cuando quieras desde Ajustes.';

  @override
  String get shiguang_guide_notice_dismiss => 'Entendido';

  @override
  String get shiguang_guide_notice_open => 'Abrir guía';

  @override
  String get shiguang_guide_topic_home => 'Inicio y exploración';

  @override
  String get shiguang_guide_topic_chat => 'Chat de personajes';

  @override
  String get shiguang_guide_topic_chatSettings => 'Ajustes del chat y memoria';

  @override
  String get shiguang_guide_topic_world => 'Mundo abierto';

  @override
  String get shiguang_guide_topic_agreement => 'Citas Shiguang';

  @override
  String get shiguang_guide_topic_affection => 'Afinidad';

  @override
  String get shiguang_guide_topic_moments => 'Muro de momentos';

  @override
  String get shiguang_guide_topic_event => 'Eventos';

  @override
  String get shiguang_guide_topic_shop => 'Tienda del evento';

  @override
  String get shiguang_guide_topic_character => 'Creación de personajes';

  @override
  String get shiguang_guide_topic_worldCreate => 'Creación de mundos';

  @override
  String get shiguang_guide_topic_profile => 'Perfil y colecciones';

  @override
  String get shiguang_guide_step_1_title => 'Encuentra tu personaje';

  @override
  String get shiguang_guide_step_1_body =>
      'Explora Recomendaciones y Encuentros, busca o guarda obras. Los mundos abiertos tienen su propio universo y elenco.';

  @override
  String get shiguang_guide_step_2_title => 'Flores diarias y avisos';

  @override
  String get shiguang_guide_step_2_body =>
      'Revisa las tareas diarias, recompensas de inicio de sesión y buzón. Los eventos y anuncios pueden incluir noticias temporales.';

  @override
  String get shiguang_guide_step_3_title => 'Cambiar de modo';

  @override
  String get shiguang_guide_step_3_body =>
      'Toca la flecha del modo actual para cambiar entre Charla, Historia, Inmersivo y Resonancia. Consulta el coste en el menú.';

  @override
  String get shiguang_guide_step_4_title => 'Regenerar o continuar';

  @override
  String get shiguang_guide_step_4_body =>
      'Regenerar reescribe la última respuesta de IA; Continuar avanza la historia. Comprueba el coste y los usos gratuitos antes de actuar.';

  @override
  String get shiguang_guide_step_5_title => 'Gestionar mensajes';

  @override
  String get shiguang_guide_step_5_body =>
      'Mantén pulsado un mensaje o usa su menú web para editar, eliminar o compartir. Eliminar mensajes puede afectar a la historia.';

  @override
  String get shiguang_guide_step_6_title => 'Más herramientas del chat';

  @override
  String get shiguang_guide_step_6_body =>
      'El menú superior derecho y las herramientas de entrada incluyen historial, memoria, perfil de personaje del jugador y estado. Puedes repetir las guías desde Ajustes.';

  @override
  String get shiguang_guide_step_7_title => 'Tu perfil de jugador';

  @override
  String get shiguang_guide_step_7_body =>
      'Elige un perfil en las herramientas del chat con tu nombre, identidad y detalles. Cada sala puede tener un perfil distinto.';

  @override
  String get shiguang_guide_step_8_title => 'Estado y memoria';

  @override
  String get shiguang_guide_step_8_body =>
      'Activa los campos de estado que quieras. Los del creador dependen de la obra. Las memorias y resúmenes ayudan a mantener la continuidad, aunque la IA puede equivocarse.';

  @override
  String get shiguang_guide_step_9_title => 'Cuatro modos del mundo';

  @override
  String get shiguang_guide_step_9_body =>
      'Usa la flecha superior para alternar Historia, Inmersión, Resonancia e Interacción. Consulta los costes en el menú.';

  @override
  String get shiguang_guide_step_10_title => 'Interactúa con los personajes';

  @override
  String get shiguang_guide_step_10_body =>
      'Interactúa con protagonistas y PNJ según las reglas del mundo. Indica a quién hablas y adónde vas para dar continuidad a la historia.';

  @override
  String get shiguang_guide_step_11_title => 'Tiempo y estado de la historia';

  @override
  String get shiguang_guide_step_11_body =>
      'Usa expresiones claras como «a la mañana siguiente». El creador define el estado; informa de incoherencias con el contexto completo.';

  @override
  String get shiguang_guide_step_12_title =>
      'Memoria y conversaciones del mundo';

  @override
  String get shiguang_guide_step_12_body =>
      'En el menú superior derecho encontrarás resúmenes, relaciones, recuerdos e historial. Regenerar y Continuar están junto a la entrada.';

  @override
  String get shiguang_guide_step_13_title => 'Citas Shiguang';

  @override
  String get shiguang_guide_step_13_body =>
      'Con los personajes y modos compatibles puedes programar llamadas o encargos cotidianos. Confirma la hora y los detalles en pantalla.';

  @override
  String get shiguang_guide_step_14_title => 'Llamadas y notificaciones';

  @override
  String get shiguang_guide_step_14_body =>
      'Comprueba los permisos de llamadas y notificaciones. La disponibilidad depende del dispositivo, sistema y personaje. Revisa el historial si pierdes una llamada.';

  @override
  String get shiguang_guide_step_15_title =>
      'Afinidad y recompensas exclusivas';

  @override
  String get shiguang_guide_step_15_body =>
      'Consulta la afinidad arriba del chat. Las interacciones y los ajustes de la obra pueden desbloquear imágenes exclusivas que encontrarás en el menú del personaje.';

  @override
  String get shiguang_guide_step_16_title => 'Muro de momentos';

  @override
  String get shiguang_guide_step_16_body =>
      'Explora conversaciones públicas y publicaciones de personajes. Busca, guarda e interactúa con las opciones disponibles.';

  @override
  String get shiguang_guide_step_17_title => 'Comprueba antes de compartir';

  @override
  String get shiguang_guide_step_17_body =>
      'Revisa los mensajes elegidos y su visibilidad. No publiques información personal ni mensajes que quieras mantener privados.';

  @override
  String get shiguang_guide_step_18_title => 'Fechas del evento';

  @override
  String get shiguang_guide_step_18_body =>
      'Consulta las fechas y las reglas. El plazo de tareas y el de canje pueden ser distintos; sigue el anuncio del evento.';

  @override
  String get shiguang_guide_step_19_title => 'Registro y tareas';

  @override
  String get shiguang_guide_step_19_body =>
      'Si hay registro diario o tareas, completa los requisitos y reclama las recompensas. Los reinicios y acciones válidas dependen del evento.';

  @override
  String get shiguang_guide_step_20_title => 'Moneda y tienda del evento';

  @override
  String get shiguang_guide_step_20_body =>
      'La moneda del evento puede ser distinta de las flores habituales. Consulta precios y límites en la tienda si está disponible.';

  @override
  String get shiguang_guide_step_21_title => 'Canjear artículos exclusivos';

  @override
  String get shiguang_guide_step_21_body =>
      'Comprueba saldo, precio, límite y fecha de canje antes de confirmar. El uso del artículo depende de su tipo.';

  @override
  String get shiguang_guide_step_22_title => 'Crear un personaje';

  @override
  String get shiguang_guide_step_22_body =>
      'Define sus datos, personalidad, trasfondo, inicio de la historia y primera frase. Los detalles claros ayudan a mantener la coherencia.';

  @override
  String get shiguang_guide_step_23_title => 'Personalizar las respuestas';

  @override
  String get shiguang_guide_step_23_body =>
      'Define campos fijos de estado y sus condiciones de visibilidad. Los pensamientos de varios personajes pueden ir en líneas separadas o en un formato propio.';

  @override
  String get shiguang_guide_step_24_title => 'Probar antes de publicar';

  @override
  String get shiguang_guide_step_24_body =>
      'Prueba el chat y comprueba el estilo y la configuración antes de guardar o publicar. Publica solo obras y recursos originales sobre los que tengas derechos.';

  @override
  String get shiguang_guide_step_25_title => 'Definir las reglas del mundo';

  @override
  String get shiguang_guide_step_25_body =>
      'Describe la época, las reglas y el trasfondo. La introducción pública y la configuración completa tienen propósitos distintos.';

  @override
  String get shiguang_guide_step_26_title => 'Personajes y PNJ';

  @override
  String get shiguang_guide_step_26_body =>
      'Crea protagonistas y PNJ en la pestaña de personajes. Especifica nombres, personalidades y relaciones para evitar confusiones.';

  @override
  String get shiguang_guide_step_27_title => 'Historia, secretos y estado';

  @override
  String get shiguang_guide_step_27_body =>
      'Define el inicio, primera frase, estado y capítulos secretos. No incluyas secretos condicionales en la descripción pública. Revisa contenido y visibilidad antes de publicar.';

  @override
  String get shiguang_guide_step_28_title => 'Decoración y colecciones';

  @override
  String get shiguang_guide_step_28_body =>
      'Gestiona perfil, temas y decoración adquirida en perfil y ajustes. Los fondos de chat y colecciones tienen sus propios accesos.';

  @override
  String get shiguang_guide_step_29_title => 'Volver a ver las guías';

  @override
  String get shiguang_guide_step_29_body =>
      'Ajustes → Guía Shiguang te permite repetir cualquier guía sin borrar el progreso.';

  @override
  String get shiguang_guide_choose_chat =>
      'Elige un personaje y abre su chat para continuar la guía.';

  @override
  String get shiguang_guide_choose_world =>
      'Elige un mundo y entra en su historia para continuar la guía.';

  @override
  String get shiguang_guide_choose_event =>
      'Abre un evento disponible desde el inicio. Si no hay ninguno, vuelve a intentarlo cuando comience un evento.';
}
