// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get changeTheme => 'Mudar a Cor do Tema';

  @override
  String get feedback => 'Feedback e Sugestões';

  @override
  String get changeLanguage => 'Mudar Idioma';

  @override
  String get allFriendsTitle => 'Todos os Amigos';

  @override
  String get noFriendsMessage => 'Você ainda não tem nenhum amigo.';

  @override
  String get unknownCharacter => 'Personagem desconhecido';

  @override
  String errorLoadingFriends(String error) {
    return 'Ocorreu um erro ao carregar a lista de amigos: $error';
  }

  @override
  String get tagGentle => 'Gentil';

  @override
  String get tagCheerful => 'Alegre';

  @override
  String get tagLively => 'Animado';

  @override
  String get tagMischievous => 'Travesso';

  @override
  String get tagRichYoungLady => 'Jovem Dama Rica';

  @override
  String get tagRichYoungMaster => 'Jovem Mestre Rico';

  @override
  String get tagWealthyFamily => 'Família Rica';

  @override
  String get tagScheming => 'Intrigante';

  @override
  String get tagPossessive => 'Possessivo';

  @override
  String get tagParanoid => 'Paranoico';

  @override
  String get tagPersistent => 'Persistente';

  @override
  String get tagUncle => 'Tio';

  @override
  String get tagAuntie => 'Tia';

  @override
  String get tagSeniorSister => 'Irmã Sênior';

  @override
  String get tagJuniorBrother => 'Irmão Júnior';

  @override
  String get tagHandsome => 'Bonito';

  @override
  String get tagStunning => 'Deslumbrante';

  @override
  String get tagContrast => 'Contraste';

  @override
  String get tagFlirty => 'Paquerador';

  @override
  String get tagAgeGap => 'Diferença de Idade';

  @override
  String get userNotFoundError => 'Usuário não encontrado';

  @override
  String get imageDataMismatchError =>
      'Os dados da imagem estão inconsistentes, por favor, selecione a imagem novamente.';

  @override
  String get createCharacterTitle => 'Criar Personagem';

  @override
  String get charAlbumTitle =>
      'Álbum de Personagens (A primeira imagem é o avatar principal)';

  @override
  String get charNameLabel => 'Nome do Personagem:';

  @override
  String get charDescSection => 'Descrição do Personagem:';

  @override
  String get charAgeLabel => 'Idade:';

  @override
  String get charJobLabel => 'Profissão:';

  @override
  String get charBirthdayLabel => 'Aniversário:(MMDD)';

  @override
  String get charGenderLabel => 'Gênero ';

  @override
  String get genderNotSelected => 'Não selecionado';

  @override
  String get genderMale => 'Masculino';

  @override
  String get genderFemale => 'Feminino';

  @override
  String get genderOther => 'Outro';

  @override
  String get charHeightLabel => 'Altura:(cm)';

  @override
  String get charAppearanceLabel => 'Descrição da aparência:';

  @override
  String get charPersonalityTagsSection => 'Tags de Personalidade';

  @override
  String get charOtherPersonalityTagsHint => 'Outras tags de personalidade...';

  @override
  String get otherSectionTitle => 'Outro';

  @override
  String get charLikesLabel =>
      'O que gosta:(por exemplo: bolo de morango, gatos, dias de chuva)';

  @override
  String get charDislikesLabel =>
      'O que não gosta:(por exemplo: melão amargo, lugares barulhentos)';

  @override
  String get charSecretsLabel =>
      'Pequenos segredos desconhecidos: (por exemplo: na verdade é uma pessoa sem senso de direção)';

  @override
  String get charMannerismsSection => 'Maneiras e gestos';

  @override
  String get charToneLabel =>
      'Tom e estilo de fala: (por exemplo: frio com estranhos)';

  @override
  String get charDialogueExampleLabel =>
      'Exemplo de diálogo: (Jogador: Você é tão bom! Personagem: ...Oh.)';

  @override
  String get charBackgroundSection => 'Histórico do Personagem:';

  @override
  String get charBackgroundHint =>
      'Insira a história de fundo do personagem (máximo 2500 palavras)';

  @override
  String get charStoryStartSection => 'Início da História:';

  @override
  String get charStoryStartHint =>
      'Insira a trama do personagem (máximo 2500 palavras)';

  @override
  String get charStorySummaryLabel =>
      'Resumo da História (máximo 50 palavras, será exibido no cartão de encontro)';

  @override
  String get charExtraInfoSection => 'Informações Adicionais do Personagem:';

  @override
  String get charExtraInfoHint => 'Insira conteúdo adicional...';

  @override
  String get charPublicToggleLabel =>
      'Tornar público para que outros jogadores possam jogar?';

  @override
  String get yes => 'Sim';

  @override
  String get no => 'Não';

  @override
  String get createButton => 'Criar';

  @override
  String get saveButton => 'Salvar';

  @override
  String get cancelButton => 'Cancelar';

  @override
  String get exitCreationTitle =>
      'Você vai sair da tela de criação de personagem';

  @override
  String get saveDraftPrompt => 'Precisa salvar como rascunho?';

  @override
  String get draftNeeded => 'Sim';

  @override
  String get draftNotNeeded => 'Não';

  @override
  String get editExtraInfoTitle => 'Editar Conteúdo Adicional';

  @override
  String get nameAndAvatarError =>
      'Por favor, preencha o nome do personagem e faça o upload de pelo menos um avatar!';

  @override
  String get savingStatus => 'Salvando...';

  @override
  String get uploadingImagesStatus => 'Fazendo upload das imagens...';

  @override
  String get maxImagesError =>
      'Só é possível fazer upload de no máximo 10 imagens.';

  @override
  String get uploadingImagesStatusShort => 'Processando imagens...';

  @override
  String get savingCharacterData => 'Salvando dados do personagem...';

  @override
  String characterCreatedSuccess(String charName) {
    return 'Personagem \"$charName\" criado!';
  }

  @override
  String get uploadImageTimeoutError =>
      'Falha ao criar o personagem: o upload da imagem expirou, por favor, verifique sua conexão com a internet.';

  @override
  String createCharacterGenericError(String error) {
    return 'Falha ao criar o personagem: $error';
  }

  @override
  String get settingsSectionAppearance => 'Aparência e Conteúdo';

  @override
  String get settingsSectionAccount => 'Gerenciamento de Conta e Conteúdo';

  @override
  String get settingsSectionAbout => 'Sobre Nós';

  @override
  String get accountManagement => 'Gerenciamento de Conta';

  @override
  String get userId => 'ID:';

  @override
  String get authMethodGoogle => 'Google';

  @override
  String get authMethodUnknown => 'Desconhecido';

  @override
  String get userIdCopied =>
      'ID do usuário copiado para a área de transferência';

  @override
  String get characterManagement => 'Gerenciamento de Personagens';

  @override
  String get viewBlockedCharacters => 'Ver Personagens Bloqueados';

  @override
  String get privacyPolicy => 'Política de Privacidade';

  @override
  String get termsOfService => 'Termos de Serviço';

  @override
  String get logoutButton => 'Sair da Conta';

  @override
  String get logoutDialogTitle => 'Você vai sair da conta?(´;ω;`)';

  @override
  String get logoutDialogActionCancel => 'Eu apertei errado';

  @override
  String get logoutDialogActionConfirm => 'Confirmar';

  @override
  String get logoutSuccessSnackbar => 'Ok! Estarei esperando você voltar(´∀` )';

  @override
  String get deleteAccountButton => 'Excluir Conta';

  @override
  String get deleteAccountDialogTitle =>
      'Você tem certeza de que deseja excluir esta conta?இдஇ';

  @override
  String get deleteAccountDialogContent =>
      'Esta ação é irreversível, todos os dados serão permanentemente excluídos!';

  @override
  String get deleteAccountDialogActionCancel => 'Não, eu não quero excluir';

  @override
  String get deleteAccountDialogActionConfirm => 'Confirmar';

  @override
  String get deleteAccountSuccessSnackbar => 'Conta excluída com sucesso.';

  @override
  String get appDisclaimer =>
      'Os personagens e cenários do jogo son puramente fictícios. Por favor, não os confunda com a realidade!';

  @override
  String appVersion(String version) {
    return 'Versão do Aplicativo: $version';
  }

  @override
  String get dialogTitleHint => 'Dica';

  @override
  String get completeProfilePrompt =>
      'Por favor, edite seu perfil para completar suas informações primeiro!';

  @override
  String get goToEdit => 'Ir para Editar';

  @override
  String get later => 'Mais tarde';

  @override
  String chattingWith(String friendName) {
    return 'Conversando com $friendName';
  }

  @override
  String chatContentWith(String friendName) {
    return 'Conteúdo do chat com $friendName';
  }

  @override
  String get chatInputHint => 'Digite uma mensagem...';

  @override
  String get characterNotFoundError => 'Dados do personagem não encontrados';

  @override
  String errorLoadingCharacterDetails(String errorDetails) {
    return 'Falha ao carregar os detalhes do personagem: $errorDetails';
  }

  @override
  String get charInitialRelationshipLabel => 'Relacionamento inicial';

  @override
  String get relationship_childhood_friend => 'Amigo de infância';

  @override
  String get relationship_senior_junior => 'Veterano/calouro';

  @override
  String get relationship_bickering_couple => 'Casal que briga';

  @override
  String get relationship_colleagues => 'Colegas de trabalho';

  @override
  String get relationship_other => 'Outro (por favor, insira manualmente)';

  @override
  String get chatModeDaily => 'Modo Diário';

  @override
  String get chatModeStory => 'Modo História';

  @override
  String get chatModeImmersive => 'Modo Imersivo';

  @override
  String get chatModeGemini => 'Companheiro de Vida';

  @override
  String get announcement_new => 'Novo Anúncio';

  @override
  String get mail_notification =>
      'Uma nova Carta do Tempo chegou! Vá verificar o Pergaminho agora!';

  @override
  String get customer_service_reply => 'Resposta do Suporte ao Cliente';

  @override
  String get system_announcement => 'Anúncio do Sistema';

  @override
  String get empty_announcement => 'Nenhum anúncio no momento.';

  @override
  String get untitled => 'Sem Título';

  @override
  String get no_content => 'Sem Conteúdo';

  @override
  String get privacy_policy_title =>
      'Política de Privacidade de Lianlian Shiguang';

  @override
  String get privacy_policy_date => 'Última atualização: 10 de abril de 2026';

  @override
  String get privacy_policy_body =>
      'Política de Privacidade de \"Lianlian Shiguang\"\nÚltima atualização: 10 de abril de 2026\n\nBem-vindo ao \"Lianlian Shiguang\". Valorizamos sua privacidade. Esta política explica como tratamos seus dados.\n\n1. Dados de Conta :\nLogin via Google/Facebook/Apple (UID, e-mail, apelido). O Firebase gerencia senhas criptografadas.\nInteração: Armazenamos diálogos para que a IA mantenha a memória dos personagens.\nDispositivo: Modelo e versão do sistema para otimização.\n\n2. Uso :\nMelhoria da IA, processamento de pagamentos e segurança do servidor.\n\n3. Parceiros :\nGoogle Cloud, Firebase, OpenRouter, xAI, Meta. Não vendemos seus diálogos para publicidade.\n\n4. Exclusão :\nDados seguros na nuvem. Você pode solicitar a exclusão permanente da conta a qualquer momento.';

  @override
  String get terms_title => 'Termos de Uso';

  @override
  String get terms_date => 'Última atualização: 10 de abril de 2026';

  @override
  String get terms_body =>
      'Termos de Uso de \"Lianlian Shiguang\"\nÚltima atualização: 10 de abril de 2026\n\nAo usar o serviço, você concorda com :\n\n1. Natureza da IA :\nRespostas geradas por IA, sem representação humana. Conteúdo pode ser fictício.\n\n2. Pontos Virtuais :\nItens virtuais não reembolsáveis após o uso.\n\n3. Conduta :\nProibido conteúdo violento, ilegal ou interferência no sistema.\n\n4. Propriedade :\nPersonagens oficiais (ex: Cheng An) e lógica pertencem à equipe. Ícones (Google/Apple) sob licença.\n\n5. Rescisão :\nSuspensão de conta em caso de violação das regras.';

  @override
  String get login_required => 'Faça login primeiro';

  @override
  String get cloud_character_mgmt => 'Gestão de Personagens na Nuvem';

  @override
  String get connection_error => 'Erro de Conexão';

  @override
  String get no_characters_met => 'Você ainda não conheceu nenhum personagem!';

  @override
  String get status_paused => 'Status: Contato Pausado';

  @override
  String get status_in_progress => 'Status: Em Progresso';

  @override
  String get unblock => 'Desbloquear';

  @override
  String get block => 'Bloquear';

  @override
  String get confirm_block_title => 'Confirmar bloqueio?';

  @override
  String block_warning_msg(String charName) {
    return 'Após o bloqueio, você não receberá mensagens de $charName temporariamente.';
  }

  @override
  String get think_again => 'Pensar Melhor';

  @override
  String get confirm_block_btn => 'Confirmar Bloqueio';

  @override
  String get no_char_info =>
      'Sem informações detalhadas deste personagem ainda...';

  @override
  String get private_mailbox => 'Caixa de Correio Privada';

  @override
  String get user_info_not_found => 'Informações do usuário não encontradas';

  @override
  String get load_failed => 'Falha ao carregar, tente novamente mais tarde';

  @override
  String get empty_mailbox => 'A caixa de correio está vazia~';

  @override
  String get system_notification => 'Notificação do Sistema';

  @override
  String get interaction_records => 'Histórico de Interação';

  @override
  String get liked_content => 'Conteúdo Curtido';

  @override
  String get my_favorites => 'Meus Favoritos';

  @override
  String get login_to_view_records => 'Faça login para ver o histórico';

  @override
  String get no_likes_yet => 'Você ainda não curtiu nenhuma postagem!';

  @override
  String get empty_favorites =>
      'Sua pasta de favoritos está vazia, explore o Saguão!';

  @override
  String get theme_sakura_pink => 'Rosa Sakura';

  @override
  String get theme_ocean_blue => 'Azul Oceano';

  @override
  String get theme_sunset_orange => 'Laranja Pôr do Sol';

  @override
  String get theme_mint_forest => 'Floresta de Menta';

  @override
  String get theme_midnight => 'Modo Meia-noite';

  @override
  String get change_atmosphere => 'Mudar Ambiente';

  @override
  String get custom_color => 'Cor Personalizada';

  @override
  String get custom_color_desc => 'Crie sua própria cor de ambiente';

  @override
  String get cancel => 'Cancelar';

  @override
  String get confirm => 'Confirmar';

  @override
  String get confirm_delete_title => 'Confirmar exclusão';

  @override
  String get confirm_delete_memory_msg =>
      'Tem certeza de que quer que ele esqueça isso? Esta ação não pode ser desfeita.';

  @override
  String get delete_btn => 'Excluir';

  @override
  String get memory_erased_msg => 'Esta memória foi apagada.';

  @override
  String get delete_failed_msg => 'Falha na exclusão';

  @override
  String get edit_memory_title => 'Editar lembrança';

  @override
  String get modify_memory_hint => 'Modificar esta memória...';

  @override
  String get memory_re_recorded_msg => 'Memória gravada novamente';

  @override
  String get update_failed_msg => 'Falha na atualização';

  @override
  String get update_favorite_failed_msg =>
      'Falha ao atualizar o status de favorito';

  @override
  String char_notebook_title(String charName) {
    return 'Caderno de $charName';
  }

  @override
  String get error_loading_memory => 'Erro ao carregar a memória';

  @override
  String get empty_notebook_msg =>
      'O caderno está vazio...\nVá conversar para que ele possa escrever tudo sobre você!';

  @override
  String get date_format_text => 'd MMM yyyy';

  @override
  String get remove_special_focus => 'Remover foco especial';

  @override
  String get mark_special_focus => 'Marcar como foco especial';

  @override
  String get edit_btn => 'Editar';

  @override
  String get load_gallery_failed => 'Falha ao carregar a galeria';

  @override
  String get traditional_chinese => 'Chinês Tradicional';

  @override
  String get all => 'Tudo';

  @override
  String get official_recommendation => 'Recomendação Oficial';

  @override
  String get my_exclusive => 'Meu Exclusivo';

  @override
  String encounter_count(int count) {
    return '$count Encontros';
  }

  @override
  String get official => 'Oficial';

  @override
  String get private => 'Privado';

  @override
  String get first_encounter => 'Primeiro Encontro';

  @override
  String char_exclusive_memory(String charName) {
    return 'Memória Exclusiva de $charName';
  }

  @override
  String affection_required_to_unlock(int affectionLevel) {
    return 'O afeto deve atingir $affectionLevel para desbloquear esta memória!';
  }

  @override
  String get affection => 'Afeto';

  @override
  String get unlock => 'Desbloquear';

  @override
  String get change_chat_bg => 'Mudar Fundo do Chat';

  @override
  String confirm_change_chat_bg(String cgDesc, String charName) {
    return 'Definir \"$cgDesc\" como fundo do chat com $charName?';
  }

  @override
  String bg_changed_to(String cgDesc) {
    return 'Fundo alterado para \"$cgDesc\"';
  }

  @override
  String get confirm_change => 'Confirmar';

  @override
  String get empty_treasure_box =>
      'O baú do tesouro está vazio...\nVá conversar para encontrar segredos escondidos!';

  @override
  String get unknown_story => 'História Desconhecida';

  @override
  String get open_this_memory => 'Abrir esta memória';

  @override
  String get open_exclusive_story => 'Abrir história exclusiva';

  @override
  String confirm_use_egg(String eggTitle) {
    return 'Experimentar \"$eggTitle\" agora?\n\n(Este item é consumível e entrará automaticamente na história após o uso)';
  }

  @override
  String get wait_a_bit => 'Esperar';

  @override
  String guiding_into_story(String eggTitle) {
    return 'Guiando para a história...';
  }

  @override
  String get use_now => 'Usar Agora';

  @override
  String playback_failed_status(String statusCode) {
    return 'Falha na reprodução, código: $statusCode';
  }

  @override
  String get playback_error => 'Ocorreu um erro de reprodução';

  @override
  String get unknown_contact => 'Contato Desconhecido';

  @override
  String call_memory_with(String charName) {
    return 'Memória de Chamada com $charName';
  }

  @override
  String unlock_affection_requirement(int affection) {
    return 'Desbloqueia com afeição $affection';
  }

  @override
  String get no_call_record =>
      'Parece não haver registro de conversa para esta chamada...';

  @override
  String get me => 'Eu';

  @override
  String get playing => 'Reproduzindo...';

  @override
  String get listen => 'Ouvir';

  @override
  String get no_exclusive_voice =>
      'Esse personagem ainda não possui uma voz exclusiva!';

  @override
  String get voice_download_success =>
      'Dados de voz baixados com sucesso, preparando para reproduzir...';

  @override
  String get onboarding_invitation => '— Convite do Tempo —';

  @override
  String get onboarding_welcome => 'Bem-vinda a Lian Lian Shi Guang';

  @override
  String get onboarding_quote =>
      '\"Todo encontro é um reencontro após uma longa separação.\"';

  @override
  String get onboarding_gift_title =>
      'Presente de Primeiro Encontro: 50 Flores';

  @override
  String get onboarding_gift_subtitle =>
      'Estas flores a acompanharão para começar sua história com ele.';

  @override
  String get onboarding_start_button => 'Comece sua Jornada no Tempo';

  @override
  String get onboarding_more_info => 'Saiba mais sobre a história';

  @override
  String get legal_agreement_prefix => 'Ao continuar, você concorda com nossos';

  @override
  String get legal_terms_button => 'Termos de Serviço';

  @override
  String get legal_and => ' e ';

  @override
  String get legal_privacy_button => 'Política de Privacidade';

  @override
  String get call_memory_title => 'Memórias de Chamadas';

  @override
  String get please_login_first => 'Por favor, faça o login primeiro';

  @override
  String get no_call_memories =>
      'Nenhuma memória de chamada salva ainda.\nNo máximo 10 registros podem ser salvos.';

  @override
  String call_with_name(String name) {
    return 'Chamada com $name';
  }

  @override
  String call_duration(String time) {
    return 'Duração: $time';
  }

  @override
  String get delete_call_title => 'Excluir Registro';

  @override
  String delete_call_confirm(String name) {
    return 'Tem certeza de que deseja excluir esta memória com $name?\n(Não pode ser desfeito)';
  }

  @override
  String get keep_it => 'Manter';

  @override
  String get confirm_delete => 'Excluir';

  @override
  String get press_mic_to_speak =>
      'Pressione o microfone para começar a falar...';

  @override
  String get call_ended => 'Chamada encerrada';

  @override
  String character_thinking(String name) {
    return '($name está pensando...)';
  }

  @override
  String character_picking_up(String name) {
    return '($name está atendendo...)';
  }

  @override
  String get call_interrupted_login =>
      '(Chamada interrompida) Por favor, faça login primeiro...';

  @override
  String get silence => '(Silêncio)';

  @override
  String get bad_signal => '(Sinal ruim...)';

  @override
  String get static_noise => '(Estática)... não consigo ouvir direito...';

  @override
  String get type_message_hint => 'Digite uma mensagem...';

  @override
  String get draft_saved_success =>
      'Rascunho salvo com sucesso no Estúdio Secreto!';

  @override
  String get draft_save_failed => 'Falha ao salvar, tente novamente mais tarde';

  @override
  String get draft_save_title => 'Deseja salvar o rascunho?';

  @override
  String get draft_save_content =>
      'Seu trabalho ainda não foi publicado, deseja salvá-lo no Estúdio Secreto primeiro?';

  @override
  String get not_save => 'Não salvar';

  @override
  String get save_draft => 'Salvar rascunho';

  @override
  String confirm_delete_char_content(String name) {
    return 'Tem certeza de que deseja excluir o personagem \"$name\"?\n\nEsta ação não pode ser desfeita!';
  }

  @override
  String get char_deleted => 'Personagem excluído';

  @override
  String get ok_button => 'Certo!';

  @override
  String get cannot_save_title => 'Não é possível salvar';

  @override
  String get cannot_save_content =>
      'Por favor, preencha o nome do personagem e faça o upload de pelo menos um avatar!';

  @override
  String get word_count_exceeded => 'Limite de palavras excedido';

  @override
  String word_count_error_detail(String field, int limit) {
    return '\"$field\" excedeu o limite de $limit palavras, reduza antes de salvar.';
  }

  @override
  String get content_missing => 'Conteúdo ausente';

  @override
  String get content_missing_personality =>
      'Preencha a \"Personalidade Detalhada\"! Escreva pelo menos 10 palavras.';

  @override
  String get content_missing_bg =>
      'A \"Apresentação do Personagem\" é muito curta! Escreva pelo menos 20 palavras para explicar o contexto.';

  @override
  String get content_missing_tone =>
      'Defina o \"Tom e Hábitos\", caso contrário, será fácil sair do personagem (OOC)!';

  @override
  String get user_not_found => 'Erro: Usuário não encontrado';

  @override
  String char_saved_success(String name, String action) {
    return 'O personagem \"$name\" foi $action!';
  }

  @override
  String save_error_detail(String error) {
    return 'Falha ao salvar: $error';
  }

  @override
  String get easter_egg_add_title => 'Adicionar Easter Egg oculto';

  @override
  String get easter_egg_edit_title => 'Editar Easter Egg';

  @override
  String get keyword_label => 'Palavra-chave de gatilho (obrigatório)';

  @override
  String get keyword_hint => 'Ex: ir ao parque de diversões, bolo de morango';

  @override
  String get egg_title_label => 'Título do Easter Egg (para jogadores)';

  @override
  String get egg_title_hint => 'Ex: Encontro de fim de semana';

  @override
  String get egg_teaser_label => 'Prévia curta (para jogadores)';

  @override
  String get egg_teaser_hint => 'Descreva o início do que vai acontecer...';

  @override
  String get egg_scene_label => 'Mudança de cena forçada (opcional)';

  @override
  String get egg_scene_hint => 'Ex: Parque de diversões, casa mal-assombrada';

  @override
  String get egg_prompt_label => 'Comando de roteiro';

  @override
  String get egg_prompt_hint =>
      'Como atuar nesta trama.\n(Sistema: A cena muda para o parque de diversões, o personagem olha para (nome do jogador) e sorri...)';

  @override
  String get confirm_button => 'Confirmar';

  @override
  String get keyword_empty_error => 'A palavra-chave não pode estar vazia';

  @override
  String get voice_custom_title => 'Personalizar voz exclusiva';

  @override
  String get voice_custom_hint => 'Ex: CEO autoritário, garoto gentil...';

  @override
  String get voice_generate_start => 'Começar a gerar';

  @override
  String get voice_bind_first =>
      'Por favor, selecione e \"vincule\" uma voz exclusiva primeiro!';

  @override
  String get voice_test_failed =>
      'Falha na audição: Clique em \"Eu escolho você!\" para vincular formalmente a voz antes de fazer ajustes finos!';

  @override
  String voice_name_default(String name) {
    return 'Voz exclusiva de $name';
  }

  @override
  String get voice_description_default =>
      'Esta é uma voz única criada para um personagem exclusivo em \"Lian Lian Shi Guang\", selecionada e gerada pelo jogador.';

  @override
  String get voice_bind_failed =>
      'Falha ao vincular voz, verifique a cota da API ou o status da rede';

  @override
  String voice_bind_success(String name) {
    return 'A voz da alma de \"$name\" foi formalmente vinculada!';
  }

  @override
  String get voice_bind_success_draft =>
      'Voz vinculada com sucesso! Agora você pode mover o controle deslizante para testar as emoções!';

  @override
  String sync_failed(String error) {
    return 'Falha na sincronização, verifique a rede: $error';
  }

  @override
  String edit_character_title(String name) {
    return 'Editar $name';
  }

  @override
  String get test_mode_tooltip => 'Teste completo de funções';

  @override
  String get test_mode_notice =>
      'O modo de teste descontará pontos conforme o preço original de cada modo e não contará para as memórias formais!';

  @override
  String get delete_character_tooltip => 'Excluir personagem';

  @override
  String get tab_basic_story => 'Básico e Trama';

  @override
  String get tab_voice => 'Voz Exclusiva';

  @override
  String get tab_relationship => 'Relações Sociais';

  @override
  String get save_changes_button => 'Salvar alterações';

  @override
  String get section_basic_info => 'Dados básicos';

  @override
  String get hint_occupation =>
      'Suporta múltiplas identidades, use barra ou vírgula (Ex: Estudante/Hacker)';

  @override
  String get hint_appearance =>
      'Ex: Cabelo prateado longo, olhos âmbar, sempre usa jaleco branco...';

  @override
  String get section_story_identity => 'Trama e sua identidade';

  @override
  String get story_identity_desc =>
      'Defina o início da história e suas configurações especiais neste save';

  @override
  String get advanced_writing_tips_title => 'Dicas de escrita avançada:\n';

  @override
  String get advanced_writing_tips_1 => 'Digite na história ou falas ';

  @override
  String get advanced_writing_tips_2 => '(nome do jogador)';

  @override
  String get advanced_writing_tips_3 =>
      ', o sistema substituirá automaticamente pelo apelido real do jogador durante o jogo!\n';

  @override
  String get advanced_writing_tips_4 => 'Exemplo: \"';

  @override
  String get advanced_writing_tips_5 => '(nome do jogador)';

  @override
  String get advanced_writing_tips_6 => ', por que você chegou tão tarde?\"';

  @override
  String get background_label => 'Histórico e mundo do personagem';

  @override
  String get background_hint =>
      'Descreva o passado e o mundo dele (Ex: cidade moderna, ABO, apocalipse). Ex: É um mundo infestado de zumbis, e ele é o soldado de elite que protege você...';

  @override
  String get story_summary_label => 'Resumo da história em uma frase';

  @override
  String get story_initial_label => 'História do encontro inicial';

  @override
  String get story_initial_hint =>
      'Ex: Você abre a porta e o vê sentado à janela. Ele se vira e diz: \"(nome do jogador), venha cá.\"';

  @override
  String get first_line_label => 'Primeira frase do personagem';

  @override
  String get first_line_hint =>
      'Ex: (nome do jogador), você finalmente chegou.';

  @override
  String get section_personality_evo => 'Evolução de personalidade e afeição';

  @override
  String get detailed_personality_label => 'Personalidade detalhada';

  @override
  String get detailed_personality_hint =>
      'Descreva o núcleo do caráter. Ex: Tsundere, duro por fora e gentil por dentro. Frio com estranhos, sorri apenas para o jogador.';

  @override
  String get affection_evo_desc =>
      'A IA julgará quando aumentar a afeição com base nestas configurações:';

  @override
  String get stage_1_label => 'Estágio 1: Estranho/Alerta (Lv1)';

  @override
  String get stage_1_hint =>
      'Reação ao se conhecerem. Condições de afeição (Ex: cortesia, não invadir a privacidade).';

  @override
  String get stage_2_label => 'Estágio 2: Familiar/Amigo (Lv2)';

  @override
  String get stage_2_hint =>
      'Mudanças após a familiaridade. Condições de afeição (Ex: compartilhar doces, falar sobre gatos).';

  @override
  String get stage_3_label => 'Estágio 3: Íntimo/Amante (Lv3)';

  @override
  String get stage_3_hint =>
      'Reação após se apaixonar completamente. Terá ciúmes? Ou ficará emburrado em silêncio?';

  @override
  String get social_interaction_label => 'Interação social e ambiental';

  @override
  String get social_interaction_hint =>
      'Ex: Como trata estranhos? Como reage a coisas que odeia?';

  @override
  String get section_habits => 'Gostos e hábitos';

  @override
  String get tone_hint_detail =>
      'Obrigatório. Ex: Fala pouco, gosta de questionar. Seu bordão é \"bobo\". Proibido usar estilo de tradução automática.';

  @override
  String get dialogue_example_hint =>
      'Jogador: Estou cansado.\nPersonagem: (Alisa a cabeça) Seja bom, vá descansar logo.';

  @override
  String get section_easter_eggs => 'Easter Eggs e tramas especiais';

  @override
  String get no_easter_eggs =>
      'Nenhum Easter Egg definido, clique abaixo para adicionar';

  @override
  String get no_scene_change => 'Não mudar cena';

  @override
  String get add_easter_egg_button => 'Adicionar Easter Egg oculto';

  @override
  String get other_extra_info => 'Outras informações suplementares';

  @override
  String get visibility_label => 'Visibilidade do personagem';

  @override
  String get visibility_public => 'Público';

  @override
  String get visibility_private => 'Privado';

  @override
  String get section_voice_gen => 'Geração de voz exclusiva dele';

  @override
  String get voice_gen_desc =>
      'Insira comandos para dar a ele uma voz única no mundo!\n(Dica: Se não gostar após gerar, você pode refazer a qualquer momento!)';

  @override
  String get voice_generating_status => 'Preparando a voz...';

  @override
  String get voice_select_prompt => 'Preparei três tipos de voz, escolha uma:';

  @override
  String voice_sample_name(int index) {
    return 'Amostra de voz $index';
  }

  @override
  String get voice_sample_desc =>
      'Clique no cartão para escolher, clique à direita para ouvir';

  @override
  String get voice_preparing => 'A voz ainda está sendo preparada...';

  @override
  String get voice_retry => 'Descartar e tentar novamente';

  @override
  String get voice_confirm_selection => 'Eu escolho você!';

  @override
  String get voice_bind_success_banner =>
      'Voz exclusiva vinculada com sucesso!';

  @override
  String get voice_remake => 'Refazer voz';

  @override
  String get voice_btn_generating => 'Gerando, aguarde...';

  @override
  String get voice_btn_generate => 'Inserir comandos para gerar voz exclusiva';

  @override
  String get voice_advanced_tuning => 'Avançado: Ajustar emoção da fala';

  @override
  String get voice_stability_low => 'Selvagem/Sopro';

  @override
  String voice_stability_value(String value) {
    return 'Racionalidade: $value';
  }

  @override
  String get voice_stability_high => 'Estável/Calmo';

  @override
  String get voice_style_low => 'Distante/Reprimido';

  @override
  String voice_style_value(String value) {
    return 'Expressão dramática: $value';
  }

  @override
  String get voice_style_high => 'Exagerado/Apaixonado';

  @override
  String get voice_test_btn_testing => 'Aplicando emoção...';

  @override
  String get voice_test_btn => 'Ouvir emoção atual';

  @override
  String get section_social_circle => 'Círculo social dele';

  @override
  String get social_circle_desc =>
      'Configure a opinião dele sobre outros personagens. Quando o jogador mencionar alguém no chat, ele reagirá com base nisso (Ex: ciúmes, raiva).';

  @override
  String get social_no_drama =>
      'Ainda não há conflitos com outros personagens...';

  @override
  String social_target(String name) {
    return 'Alvo: $name';
  }

  @override
  String social_attitude(String attitude) {
    return 'Opinião: $attitude';
  }

  @override
  String social_edit_title(String name) {
    return 'Editar opinião sobre $name';
  }

  @override
  String get social_attitude_label => 'A opinião / Atitude dele';

  @override
  String get social_attitude_hint =>
      'Ex: Acha o outro irritante, mas no fundo depende dele...';

  @override
  String get social_save_changes => 'Salvar alterações';

  @override
  String get social_add_title => 'Adicionar relação';

  @override
  String get social_select_target => 'Selecionar alvo';

  @override
  String get social_thoughts_label => 'A opinião dele sobre esta pessoa...';

  @override
  String get social_thoughts_hint =>
      'Ex: Aquele pianista é muito barulhento...';

  @override
  String get social_add_confirm => 'Confirmar adição';

  @override
  String get gallery_load_failed =>
      'Falha ao carregar imagem\nVerifique a rede.';

  @override
  String gallery_affection_req(int level) {
    return 'Afeição $level';
  }

  @override
  String get gallery_upload_limit => 'Máximo de 10 imagens permitido';

  @override
  String get gallery_photo_setup => 'Definir condições de desbloqueio';

  @override
  String get gallery_photo_desc_label => 'O que é esta foto?';

  @override
  String get gallery_photo_desc_hint => 'Ex: Foto de pijama, foto de encontro';

  @override
  String get gallery_photo_req_label =>
      'Quanta afeição necessária para desbloquear?';

  @override
  String get gallery_photo_req_hint => 'Insira um número, 0 significa grátis';

  @override
  String get gallery_cancel_upload => 'Cancelar upload';

  @override
  String get gallery_confirm_add => 'Confirmar adição';

  @override
  String get default_photo_desc => 'Foto exclusiva';

  @override
  String get draft_photo_desc => 'Foto rascunho';

  @override
  String get loading_text => 'Carregando...';

  @override
  String get default_unnamed_character => 'Personagem sem nome';

  @override
  String elevenlabs_error(String code) {
    return 'Erro ElevenLabs: $code';
  }

  @override
  String get voice_sample_script =>
      '(Limpa a garganta) Olá. Este é um teste de voz exclusivo para mim. Nos próximos dias, estarei aqui com você. Seja nos momentos felizes ou tristes, você pode compartilhar comigo. Você se sente confortável com este ritmo e tom de voz? Se gostar, vamos definir esta voz como minha voz exclusiva para conversar com você. Ansioso por cada um dos nossos dias futuros.';

  @override
  String get voice_test_script =>
      'Você realmente sabe o que estou pensando cada vez que olho para você? ... Realmente não sei o que fazer com você.';

  @override
  String get field_background => 'Histórico do Personagem';

  @override
  String get field_tone => 'Tom e Hábitos';

  @override
  String get field_initial_story => 'História Inicial';

  @override
  String get update_action => 'Atualizar';

  @override
  String get default_new_player => 'Novo Jogador';

  @override
  String get translating_status => 'Traduzindo...';

  @override
  String get translate_profile_btn => 'Traduzir Conteúdo do Perfil';

  @override
  String translate_failed(String error) {
    return 'Falha na tradução: $error';
  }

  @override
  String get like_own_char_warning =>
      'Você não pode curtir um personagem criado por você mesmo!';

  @override
  String get like_success_msg =>
      'Curtida enviada! O criador ficará muito feliz';

  @override
  String get unlike_success_msg => 'Curtida removida ';

  @override
  String get like_label => 'Curtir';

  @override
  String get dislike_label => 'Não curtir';

  @override
  String get block_char => 'Bloquear este personagem';

  @override
  String get char_blocked_msg => 'Personagem bloqueado.';

  @override
  String get dislike_dialog_title => 'Não gostou deste personagem?';

  @override
  String get dislike_dialog_subtitle =>
      'Diga-nos o motivo em segredo, faremos uma análise:';

  @override
  String get dislike_hint => 'Configurações chatas, imagens inadequadas...';

  @override
  String get dislike_thanks =>
      'Obrigado pelo feedback! Recebemos sua mensagem secreta.';

  @override
  String get dislike_submit => 'Enviar em segredo';

  @override
  String get report_title => 'Denunciar Comentário';

  @override
  String get report_subtitle =>
      'Selecione o motivo da denúncia:\nAnalisaremos o conteúdo o mais rápido possível.';

  @override
  String get report_opt_1 => 'Conteúdo pornográfico ou violência gráfica';

  @override
  String get report_opt_2 => 'Difamação, insulto ou ataque ao personagem';

  @override
  String get report_opt_3 => 'Discurso de ódio ou ataque pessoal';

  @override
  String get report_opt_4 => 'Spam ou fraude publicitária';

  @override
  String get report_opt_5 => 'Outro conteúdo impróprio';

  @override
  String get report_confirm => 'Confirmar Denúncia';

  @override
  String get report_success =>
      'Denúncia enviada, notificação recebida! O conteúdo será analisado em breve ';

  @override
  String get report_failed =>
      'Falha na denúncia, verifique sua conexão de rede.';

  @override
  String get lore_delete_title => ' Aviso: Apagar Memória';

  @override
  String get lore_delete_content =>
      'Esta memória desaparecerá para sempre uma vez apagada, tem certeza de que deseja excluí-la?';

  @override
  String get lore_delete_cancel => 'Erro de clique';

  @override
  String get lore_delete_confirm => 'Confirmar exclusão';

  @override
  String get lore_delete_success =>
      'Fragmento de memória apagado completamente.';

  @override
  String get lore_add_title => 'Escrever Nova Memória ';

  @override
  String get lore_edit_title => 'Editar Fragmento de Memória ';

  @override
  String get lore_title_label => 'Título da Memória';

  @override
  String get lore_title_hint => 'Ex: O dia chuvoso do primeiro encontro';

  @override
  String get lore_teaser_label => 'Resumo / Introdução';

  @override
  String get lore_teaser_hint => 'Breve descrição exibida no cartão...';

  @override
  String get lore_content_label => 'Conteúdo Completo da Memória';

  @override
  String get lore_content_hint =>
      'Escreva a história detalhada ou as configurações aqui...';

  @override
  String get lore_lock_label => 'Selar esta Memória';

  @override
  String get lore_lock_desc =>
      'Ao marcar, apenas o criador poderá ver, os jogadores não terão acesso';

  @override
  String get lore_empty_error =>
      'O título e o conteúdo não podem estar vazios!';

  @override
  String get lore_add_success => 'Nova memória selada com sucesso!';

  @override
  String get lore_publish => 'Publicar Memória';

  @override
  String get lore_save_edit => 'Salvar Alterações';

  @override
  String lore_write_first(Object pronoun) {
    return 'Venha escrever o primeiro passado para $pronoun!';
  }

  @override
  String lore_waiting(Object pronoun) {
    return 'Aguardando a história com $pronoun...';
  }

  @override
  String get lore_sealed_msg =>
      'Esta memória foi selada e não pode ser visualizada no momento.';

  @override
  String get lore_not_open_msg =>
      'Esta memória ainda não está aberta ao público...';

  @override
  String get lore_unnamed => 'Fragmento Sem Nome';

  @override
  String get lore_add_btn_limit =>
      'Escrever novo fragmento de memória (máximo 10)';

  @override
  String get lore_collapse => 'Fechar Carta';

  @override
  String get echo_delete_title => ' Excluir Comentário';

  @override
  String get echo_delete_content =>
      'Tem certeza de que deseja excluir este Eco do Espaço-Tempo?\nUma vez excluído, não poderá ser recuperado!';

  @override
  String get echo_keep => 'Manter';

  @override
  String get echo_clear_success => 'Eco do espaço-tempo limpo';

  @override
  String get echo_energy_full_title => 'Energia Cósmica no Limite';

  @override
  String get echo_energy_full_content =>
      'Sua energia do espaço-tempo atingiu o limite (máximo 3), exclua suas experiências antigas para abrir novos registros cósmicos!';

  @override
  String get echo_write_title => 'Deixe seu Eco do Espaço-Tempo';

  @override
  String get echo_write_subtitle =>
      'Escreva sua experiência ou frases inspiradoras aqui!';

  @override
  String get echo_hint =>
      '「Mesmo que seja o fim do mundo, priorizarei sua respiração...」';

  @override
  String get echo_theme_label => 'Escolha a borda da nota:';

  @override
  String get theme_butterfly => 'Borboleta';

  @override
  String get theme_sprout => 'Broto';

  @override
  String get theme_star => 'Céu Estrelado';

  @override
  String get theme_planet => 'Planeta';

  @override
  String get echo_publish_btn => 'Publicar Registro do Espaço-Tempo';

  @override
  String get echo_wall_title => 'Mural de Ecos do Espaço-Tempo';

  @override
  String get echo_leave_memory => 'Deixar Experiência';

  @override
  String get echo_empty_msg =>
      'Nenhum viajante do espaço-tempo deixou um registro ainda...\nVocê quer ser o primeiro?';

  @override
  String get creator_label => 'Criador';

  @override
  String get follow_btn => 'Seguir';

  @override
  String get followed_btn => 'Seguindo';

  @override
  String get follow_own_warning => 'Criadores não podem seguir a si mesmos!';

  @override
  String follow_success_msg(String playerName, String creatorName) {
    return ' $playerName seguiu $creatorName!';
  }

  @override
  String get mailbox_follow_title => 'Novo Guardião Obtido ';

  @override
  String mailbox_follow_body(String playerName) {
    return '$playerName acabou de seguir você!';
  }

  @override
  String get tab_private_profile => 'Perfil Privado';

  @override
  String get tab_memory_fragments => 'Fragmentos de Memória';

  @override
  String get tab_time_echoes => 'Ecos do Espaço-Tempo';

  @override
  String get chat_free_btn => 'Chat (Grátis)';

  @override
  String get start_story_btn => 'Iniciar História';

  @override
  String get default_chat_initial => 'Precisa de algo?';

  @override
  String get gallery_title => 'Fundo de Chamada Exclusivo';

  @override
  String gallery_current_affection(String value) {
    return 'Nível de afeição atual: $value';
  }

  @override
  String get gallery_empty => 'Ainda não há fotos no álbum';

  @override
  String gallery_unlocked_msg(String desc) {
    return 'Fundo definido como \"$desc\"!';
  }

  @override
  String gallery_lock_msg(String value) {
    return 'Alcance o nível de afeição $value para desbloquear!';
  }

  @override
  String get gallery_reset_bg => 'Fundo de chamada padrão restaurado';

  @override
  String get background_story_title => 'História do primeiro encontro';

  @override
  String get background_story_empty =>
      'Este personagem é muito misterioso e ainda não possui uma história de primeiro encontro...';

  @override
  String followed_creator_msg(String creatorName) {
    return 'Seguindo $creatorName';
  }

  @override
  String get mailbox_title => 'Caixa de Entrada Exclusiva';

  @override
  String get mailbox_empty =>
      'A caixa de entrada está vazia. Vá publicar algo para atraí-lo!';

  @override
  String get new_notification => 'Nova Notificação';

  @override
  String get default_he => 'Ele';

  @override
  String affection_upgrade_title(String charName) {
    return 'O afeto de $charName por você aumentou!';
  }

  @override
  String get flower_reward => 'Recebeu 5 pontos de flores';

  @override
  String get affection_quote_lv5 =>
      '「Não esperava... que você se tornasse tão importante para mim. Tão importante que... não consigo imaginar um mundo sem você.」';

  @override
  String get affection_quote_lv4 =>
      '「A coisa mais sortuda da minha vida foi, provavelmente, naquele dia, olhar para trás e ver você.」';

  @override
  String get affection_quote_lv3 =>
      '「Ultimamente... percebi que ando distraído com mais frequência, e minha cabeça está completamente cheia de você.」';

  @override
  String get affection_quote_lv2 =>
      '「Já que é o seu convite, suponho que eu possa liberar um pouco de tempo, não é impossível.」';

  @override
  String get affection_quote_lv1 =>
      '「Tenho visto você com frequência ultimamente, e sinto... que não odeio essa frequência de encontros.」';

  @override
  String get affection_quote_lv0 =>
      '「Então você também está aqui. Isso seria algum tipo de destino curioso?」';

  @override
  String get lore_edit_success =>
      'Fragmento de memória atualizado com sucesso!';

  @override
  String get delete_failed_network =>
      'Falha ao excluir, verifique a rede ou as permissões.';

  @override
  String get ai_chat_language => 'Português';

  @override
  String get ai_chat_language_code => 'pt-PT';

  @override
  String get chat_home_title => 'Mensagens';

  @override
  String get call_memory_tooltip => 'Memórias de Chamadas';

  @override
  String get login_to_view_chat => 'Faça login para ver o histórico';

  @override
  String load_chat_failed(String error) {
    return 'Falha ao carregar lista: $error';
  }

  @override
  String get chat_list_empty => 'A sala de chat está vazia...';

  @override
  String get go_to_encounter => 'Vá em \"Encontro\" para falar com alguém!';

  @override
  String confirm_delete_chat(String charName) {
    return 'Tem certeza de que deseja excluir a conversa com $charName?';
  }

  @override
  String affection_score_short(String score) {
    return 'Afeição $score';
  }

  @override
  String get character_not_found =>
      'Dados não encontrados; o personagem pode ter sido excluído.';

  @override
  String get preparing_chat_room => 'Preparando sua sala de chat exclusiva...';

  @override
  String get rename_chat_title => 'Nomeie esta memória';

  @override
  String get rename_chat_hint =>
      'Ex: Mudar (Cheng Yu) para (Contagem Regressiva para o Divórcio)';

  @override
  String get save_tag_btn => 'Salvar Etiqueta';

  @override
  String get room_name_updated => 'Nome da sala atualizado!';

  @override
  String update_failed(String error) {
    return 'Falha na atualização: $error';
  }

  @override
  String get chat_mode_daily => 'Diário';

  @override
  String get chat_mode_story => 'História';

  @override
  String get chat_mode_immersive => 'Imersivo';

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
      'Dados do personagem não encontrados. Volte e tente novamente ou verifique a rede.';

  @override
  String get chat_jump_success => 'Saltou para esta parte da memória';

  @override
  String get chat_create_room_failed =>
      'A conexão parece instável. Falha ao criar sala, tente novamente.';

  @override
  String get chat_secret_file_title => 'Arquivo Confidencial';

  @override
  String get chat_secret_file_desc =>
      'O arquivo de alma deste personagem foi arquivado ou definido como privado. Os detalhes estão temporariamente indisponíveis.';

  @override
  String get chat_understood => 'Entendi';

  @override
  String chat_egg_unlocked(String title) {
    return 'Nova memória obtida: $title';
  }

  @override
  String get chat_egg_saved =>
      'Adicionado automaticamente à sua mochila exclusiva';

  @override
  String get chat_points_not_enough_title => 'Flores Insuficientes';

  @override
  String get chat_points_not_enough_desc =>
      'Suas flores não são suficientes! Vá à loja para recarregar.';

  @override
  String chat_call_confirm_title(String name) {
    return 'Ligar para $name?';
  }

  @override
  String get chat_call_rule_1 => 'Cada chamada custará 20 flores';

  @override
  String get chat_call_rule_2 =>
      'A chamada dura um minuto. Se não puder falar, pode usar texto';

  @override
  String get chat_call_rule_3 =>
      'Recomendamos o uso de fones de ouvido para ouvir a voz dele com clareza';

  @override
  String get chat_call_btn_cancel => 'Agora não';

  @override
  String get chat_call_pref_title => 'Defina suas preferências de chamada';

  @override
  String get chat_call_lang_select => 'Escolher idioma da chamada';

  @override
  String get chat_call_save_memory => 'Salvar memória desta chamada';

  @override
  String get chat_call_save_memory_desc =>
      'Pode ser ouvida novamente após o fim da chamada';

  @override
  String get chat_call_btn_start => 'Iniciar chamada';

  @override
  String chat_points_shortage(String points) {
    return 'Pontos de flores insuficientes! Você tem $points pontos';
  }

  @override
  String get chat_room_not_ready =>
      'A sala de chat não está pronta, entre novamente.';

  @override
  String get chat_stop_generating_msg =>
      'Resposta interrompida, pontos não foram deduzidos';

  @override
  String get chat_heartbeat_up => 'O coração dele acelerou...';

  @override
  String get chat_heartbeat_down => 'O olhar dele esfriou...';

  @override
  String get chat_msg_copy => 'Copiar conteúdo';

  @override
  String get chat_msg_copied => 'Copiado para a área de transferência!';

  @override
  String get chat_msg_report => 'Denunciar esta conversa';

  @override
  String get chat_msg_suggest => 'Dar sugestão';

  @override
  String get chat_report_title => 'Denunciar esta conversa';

  @override
  String get chat_report_lang => 'Idioma estrangeiro detectado';

  @override
  String get chat_report_inapp => 'Resposta inadequada';

  @override
  String get chat_report_context => 'Contexto sem conexão';

  @override
  String get chat_report_other => 'Outros motivos';

  @override
  String get chat_report_hint => 'Descreva o problema encontrado...';

  @override
  String get chat_report_submit => 'Enviar';

  @override
  String get chat_report_success =>
      'Denúncia enviada, faremos os ajustes em breve';

  @override
  String get chat_suggest_title => 'Dar sugestões';

  @override
  String get chat_suggest_hint => 'Escreva sua valiosa opinião...';

  @override
  String get chat_suggest_success =>
      'Obrigado pela sugestão, trataremos disso em breve';

  @override
  String get chat_del_warn =>
      'As mensagens não podem ser recuperadas após serem excluídas.';

  @override
  String get chat_reset_title => 'Redefinir memória';

  @override
  String get chat_reset_desc =>
      'Escolha o nível de redefinição:\n\n1. 【Apenas Chat】: Limpa o histórico, mas mantém o afeto.\n2. 【Redefinição Total】: Tudo volta ao zero, como no primeiro encontro.';

  @override
  String get chat_reset_only_chat => 'Apenas histórico de chat';

  @override
  String get chat_reset_full => 'Redefinição total';

  @override
  String get chat_reset_full_msg =>
      'Tudo voltou ao início, ele não se lembra mais de você...';

  @override
  String get chat_reset_chat_msg =>
      'Chat esvaziado, mas o amor dele por você permanece.';

  @override
  String get chat_edit_ai_hint => 'Editar a resposta dele...';

  @override
  String get chat_edit_user_hint => 'Insira o novo conteúdo...';

  @override
  String chat_no_voice_msg(String name) {
    return 'Ainda não há voz para $name...';
  }

  @override
  String get chat_poke_btn => 'Cutucar';

  @override
  String get chat_poke_success =>
      'Cutucamos o criador por você! Fique atenta para quando a voz dele estiver online~';

  @override
  String chat_gift_points_needed(String cost) {
    return 'Pontos de flores insuficientes! Precisa de $cost pontos';
  }

  @override
  String get chat_levelup_soulmate => 'Alma Gêmea';

  @override
  String get chat_levelup_normal => 'Relação subiu de nível!';

  @override
  String get chat_levelup_btn_soulmate => 'Gravar na alma';

  @override
  String get chat_levelup_btn_normal => 'Aceitar com emoção';

  @override
  String get chat_loc_title => 'Enviar localização virtual';

  @override
  String get chat_loc_custom_btn => 'Enviar localização personalizada';

  @override
  String get chat_loc_hint => 'Inserir outro lugar... (Ex: No seu coração)';

  @override
  String get chat_loc_1 => 'Embaixo da sua casa';

  @override
  String get chat_loc_2 => 'Na escola';

  @override
  String get chat_loc_3 => 'No café que acabamos de passar';

  @override
  String get chat_loc_4 => 'Na conveniência';

  @override
  String get chat_interact_title => 'O que quer fazer com ele?';

  @override
  String get chat_interact_action => 'Cutucadas e pequenos gestos';

  @override
  String get chat_interact_gift => 'Enviar um presente (consome flores )';

  @override
  String get chat_action_poke => 'Cutucar bochecha';

  @override
  String get chat_action_hug => 'Pedir um abraço';

  @override
  String get chat_action_hand => 'Segurar a mão escondido';

  @override
  String get chat_dice_btn => 'Lançar dados';

  @override
  String get chat_loading_failed =>
      'Falha ao carregar memória, volte e tente novamente.';

  @override
  String get chat_test_mode_msg =>
      'Modo de teste ativado, converse à vontade! (As conversas não serão salvas)';

  @override
  String get chat_empty_msg => 'Comece uma jornada emocionante com ele!';

  @override
  String get chat_ai_typing => 'Ele está respondendo...';

  @override
  String get chat_input_hint_default => 'O que quer dizer para ele...';

  @override
  String get chat_typing_indicator => 'Digitando...';

  @override
  String get chat_menu_search => 'Pesquisar conversa';

  @override
  String get chat_menu_gallery => 'Memórias e fundos exclusivos';

  @override
  String get chat_menu_aboutme => 'Sobre mim';

  @override
  String get chat_menu_memo => 'Memorando para ele';

  @override
  String get chat_menu_period => 'Seguimento menstrual';

  @override
  String get chat_menu_reset => 'Redefinir memória';

  @override
  String get chat_search_hint => 'Qual conversa doce você quer reviver?';

  @override
  String get chat_search_empty => 'Memória não encontrada';

  @override
  String get chat_search_you => 'Você disse';

  @override
  String get chat_search_him => 'Ele disse';

  @override
  String get chat_tool_backpack => 'Mochila';

  @override
  String get chat_tool_story => 'Resumo da história';

  @override
  String get chat_tool_photo => 'Fotos';

  @override
  String get chat_tool_record => 'Gravação';

  @override
  String get chat_tool_profile => 'Arquivo ShiGuang';

  @override
  String get chat_tool_interact => 'Interações';

  @override
  String get chat_record_recording => 'Gravando...';

  @override
  String get chat_record_start => 'Clique no microfone para gravar';

  @override
  String get chat_record_done => 'Gravação concluída';

  @override
  String get chat_mode_daily_desc =>
      'Chat diário leve e divertido, como amigos!';

  @override
  String get chat_mode_story_desc =>
      'Progressão da história como em um romance.';

  @override
  String get chat_mode_immersive_desc =>
      'Experiência sensorial máxima, interação profunda sem limites.';

  @override
  String get chat_switch_mode_title => 'Alternar modo de chat';

  @override
  String get chat_voice_call => 'Chamada de voz';

  @override
  String chat_sys_gift(String playerName, String giftName) {
    return '【Evento do Sistema】$playerName enviou um 【$giftName】.';
  }

  @override
  String get rel_title_soulmate => 'Alma Gêmea/Amor Profundo';

  @override
  String get rel_title_lover => 'Fase de Paixão/Namorado Exclusivo';

  @override
  String get rel_title_ambiguous => 'Fase Ambígua/Testando Terreno';

  @override
  String get rel_title_friend => 'Amigo Comum/Afeição Surgindo';

  @override
  String get rel_title_acquaintance => 'Conhecido/Ligeiramente Familiar';

  @override
  String get rel_title_stranger => 'Estranho/Recém-conhecidos';

  @override
  String get rel_title_tense => 'Relação Tensa/Sentindo Irritação';

  @override
  String get rel_title_avoiding => 'Como Estranhos/Evitando Deliberadamente';

  @override
  String get rel_title_hostile => 'Extrema Repulsa/Hostilidade Fria';

  @override
  String get rel_title_nemesis => 'Inimigo Mortal/Nunca se Ver Novamente';

  @override
  String get rel_msg_soulmate =>
      '「Não esperava... que você se tornasse tão importante para mim. Tão importante que... não consigo imaginar um mundo sem você.」';

  @override
  String get rel_msg_lover =>
      '「A coisa mais sortuda da minha vida foi, provavelmente, naquele dia, olhar para trás e ver você.」';

  @override
  String get rel_msg_ambiguous =>
      '「Ultimamente... percebi que ando distraído com mais frequência, e minha cabeça está completamente cheia de você.」';

  @override
  String get rel_msg_friend =>
      '「Já que é o seu convite, suponho que eu possa liberar um pouco de tempo, não é impossível.」';

  @override
  String get rel_msg_acquaintance =>
      '「Tenho visto você com frequência ultimamente, e sinto... que não odeio essa frequência de encontros.」';

  @override
  String get rel_msg_stranger =>
      '「Então você também está aqui. Isso seria algum tipo de destino curioso?」';

  @override
  String chat_edit_char_count(String count) {
    return '$count caracteres';
  }

  @override
  String get chat_mysterious_player => 'Jogador Misterioso';

  @override
  String chat_poke_message(String playerName, String characterName) {
    return 'O jogador $playerName está ansioso para ouvir a voz de $characterName, vá gerá-la agora!';
  }

  @override
  String get gift_heart => 'Coração';

  @override
  String get gift_flower => 'Flor';

  @override
  String get gift_sun => 'Sol';

  @override
  String get gift_confetti => 'Confete';

  @override
  String get gift_coffee => 'Café';

  @override
  String get gift_cake => 'Bolo';

  @override
  String get chat_action_poke_prompt =>
      '(O jogador estende a mão de repente e cutuca sua bochecha de brincadeira)';

  @override
  String get chat_action_hug_prompt =>
      '(O jogador abre os braços carente, pedindo um abraço caloroso)';

  @override
  String get chat_action_hand_prompt =>
      '(O jogador segura sua mão discretamente debaixo da mesa)';

  @override
  String get chat_menu_send_location => 'Enviar Localização Virtual';

  @override
  String get weekday_mon => '(Seg)';

  @override
  String get weekday_tue => '(Ter)';

  @override
  String get weekday_wed => '(Qua)';

  @override
  String get weekday_thu => '(Qui)';

  @override
  String get weekday_fri => '(Sex)';

  @override
  String get weekday_sat => '(Sáb)';

  @override
  String get weekday_sun => '(Dom)';

  @override
  String chat_egg_unlocked_dynamic(String memoryName) {
    return 'Nova memória obtida: $memoryName';
  }

  @override
  String get chat_egg_saved_his_backpack =>
      'Adicionado automaticamente à sua mochila exclusiva';

  @override
  String get chat_profile_updated_msg =>
      'Arquivo ShiGuang atualizado! Ele se lembrará das suas configurações mais recentes';

  @override
  String get comment_loading_author => 'Carregando...';

  @override
  String comment_post_failed(String error) {
    return 'Falha ao comentar, verifique a rede: $error';
  }

  @override
  String get comment_delete_confirm_desc =>
      'Tem certeza de que deseja excluir permanentemente este comentário?';

  @override
  String get comment_delete_failed => 'Falha ao excluir, verifique sua conexão';

  @override
  String get comment_identity_title => 'Escolher Identidade';

  @override
  String get comment_identity_myself => 'Eu mesmo';

  @override
  String get comment_report_title => 'Confirmar Denúncia';

  @override
  String get comment_report_rules_title => 'Regras de Denúncia de Comentários';

  @override
  String get comment_report_rules_desc =>
      '1ª infração: Aviso do sistema e um registro de violação.\n2⃣ 2ª infração: Proibição de comentar por 1 dia.\n3⃣ Reincidência: Função de denúncia desativada por 14 dias e visibilidade reduzida.\n\nPara casos de malícia grave:\nProibição de interagir com personagens por 1 dia e ID postado no mural por 3 dias (proibido alterar o ID durante este tempo).\n\nApós o envio da denúncia, o resultado final será enviado via [Correio do Jogo].\nPor favor, respeite os outros e denuncie com sensatez.';

  @override
  String get comment_report_understood => 'Eu entendi';

  @override
  String get comment_report_confirm_desc =>
      'Tem certeza de que deseja denunciar este comentário?\nDenúncias mal-intencionadas podem resultar em punição.';

  @override
  String get comment_report_submit_btn => 'Confirmar Denúncia';

  @override
  String get comment_report_success =>
      'Obrigado pela denúncia, verificaremos o mais breve possível!';

  @override
  String get comment_report_failed =>
      'Falha ao enviar denúncia, tente novamente mais tarde.';

  @override
  String get comment_option_delete => 'Excluir Comentário';

  @override
  String get comment_option_report => 'Denunciar Comentário';

  @override
  String comment_time_days_ago(String days) {
    return 'há $days dias';
  }

  @override
  String comment_time_hours_ago(String hours) {
    return 'há $hours horas';
  }

  @override
  String comment_time_mins_ago(String mins) {
    return 'há $mins minutos';
  }

  @override
  String get comment_time_just_now => 'Agora mesmo';

  @override
  String get comment_sheet_title => 'Comentários';

  @override
  String get comment_empty_state =>
      'Ainda não há comentários, seja o primeiro!';

  @override
  String get comment_reply_btn => 'Responder';

  @override
  String comment_replying_to(String name) {
    return 'Respondendo a @$name';
  }

  @override
  String comment_input_hint(String name) {
    return 'Comentar como $name...';
  }

  @override
  String char_story_expect(String pronoun) {
    return 'Ansioso(a) pela história com $pronoun...';
  }

  @override
  String get common_update_failed => 'Falha ao atualizar, verifique a rede';

  @override
  String get char_edit_fragment => 'Editar fragmento';

  @override
  String char_dislikes(String dislikes) {
    return 'Não gosta: $dislikes';
  }

  @override
  String char_likes(String likes) {
    return 'Gosta: $likes';
  }

  @override
  String char_age_occupation(String age, String job) {
    return '$age anos | $job';
  }

  @override
  String get common_got_it => 'Entendi';

  @override
  String get common_add_failed => 'Falha ao adicionar, verifique a rede';

  @override
  String common_delete_failed_with_err(String error) {
    return 'Falha ao excluir, verifique o estado da rede: $error';
  }

  @override
  String get char_exclusive_guardian => 'Guardião Exclusivo';

  @override
  String mailbox_like_body(String playerName, String charName) {
    return '$playerName curtiu $charName!';
  }

  @override
  String chat_translation_prefix(String content) {
    return '[Trad] $content (Este é o conteúdo emocional traduzido)';
  }

  @override
  String get player_default_nickname => 'Viajante';

  @override
  String get moment_create_title => 'Criar Nova Publicação';

  @override
  String get moment_create_post_btn => 'Publicar';

  @override
  String get moment_create_hint => 'Compartilhe algo novo...';

  @override
  String get moment_create_error_empty =>
      'Pelo menos texto ou uma imagem é necessário!';

  @override
  String get moment_create_error_failed =>
      'Falha ao publicar, tente novamente mais tarde';

  @override
  String get moment_create_visibility_public => 'Público (Visível para todos)';

  @override
  String get moment_create_visibility_private =>
      'Privado (Visível apenas para amigos)';

  @override
  String chat_player_sent_location(String location) {
    return '(O jogador enviou uma localização: $location)';
  }

  @override
  String get chat_you => 'Você';

  @override
  String get chat_opponent => 'Oponente';

  @override
  String chat_dice_duel_result(String name) {
    return '[Evento do Sistema] Duelo de dados com $name! O resultado saiu...';
  }

  @override
  String get chat_loading_status => 'Carregando...';

  @override
  String chat_error_load_msg(String error) {
    return 'Falha ao carregar a mensagem: $error';
  }

  @override
  String get chat_voice_msg_label => 'Mensagem de voz';

  @override
  String chat_special_story_trigger(String title) {
    return '[História Especial Desbloqueada: $title]';
  }

  @override
  String common_edit_failed(String error) {
    return 'Falha ao editar: $error';
  }

  @override
  String common_reset_failed(String error) {
    return 'Falha ao redefinir: $error';
  }

  @override
  String get chat_default_greeting => 'Olá...';

  @override
  String get chat_memory_cleared => 'Memória completamente apagada';

  @override
  String get chat_history_reset => 'Conversa redefinida';

  @override
  String chat_profile_full(String name, String identity, String birthday,
      String height, String appearance, String job, String intro) {
    return '[ Arquivo ShiGuang Exclusivo - $name ]\n━━━━━━━━━━━━━━━━━━\nNome: $identity\nAniversário: $birthday\nAltura: $height\nAparência: $appearance\nProfissão: $job\n\n[ Sobre os Fragmentos da Alma Dela ]\n$intro\n━━━━━━━━━━━━━━━━━━';
  }

  @override
  String chat_profile_locked(String nickname, String birthday) {
    return '[ Arquivo ShiGuang Exclusivo ]\n━━━━━━━━━━━━━━━━━━\nApelido: $nickname\nAniversário: $birthday\n\nOutros dados do personagem ainda não estão desbloqueados...\n(Preencha o perfil completo para deixá-lo conhecer você melhor no universo paralelo! )\n━━━━━━━━━━━━━━━━━━';
  }

  @override
  String get profile_unnamed_file => 'Arquivo sem nome';

  @override
  String get chat_default_player_name => 'Jogador';

  @override
  String get error_system_confusion =>
      'O sistema está um pouco confuso, tente novamente.';

  @override
  String get error_msg_send_failed =>
      'Falha ao enviar mensagem, tente novamente.';

  @override
  String get error_system_busy =>
      'Sistema ocupado, tente novamente mais tarde.';

  @override
  String get error_network_unavailable =>
      'No momento, não é possível conectar, tente novamente.';

  @override
  String chat_call_ended(String name, String time) {
    return 'Chamada encerrada, você falou com $name por $time';
  }

  @override
  String chat_exclusive_story(String title) {
    return 'História Exclusiva: $title';
  }

  @override
  String chat_teaser_exclusive(String name) {
    return 'Esta é uma memória oculta exclusiva para você e $name...';
  }

  @override
  String chat_teaser_keyword(String keyword) {
    return 'Uma memória exclusiva sobre \"$keyword\" foi desbloqueada silenciosamente...';
  }

  @override
  String chat_hidden_event_trigger(String title, String scene) {
    return '[Evento Oculto Acionado: $title]\n$scene';
  }

  @override
  String get chat_first_line_fallback =>
      '......(Ele olha para você em silêncio, como se esperasse você falar primeiro)';

  @override
  String get chat_new_room_created => 'Nova sala de chat criada';

  @override
  String portfolio_title(String nickname) {
    return 'Portfólio de $nickname';
  }

  @override
  String get enter_secret_studio => 'Entrar no meu estúdio secreto';

  @override
  String get no_public_character_mine =>
      'Você ainda não publicou nenhum personagem público!\nVá para o estúdio e crie um';

  @override
  String get no_public_character_other =>
      'Este criador ainda não publicou nenhum personagem...';

  @override
  String get delete_draft_title => 'Excluir Rascunho';

  @override
  String get confirm_delete_draft_msg =>
      'Tem certeza de que deseja excluir este personagem inacabado?\n(Não pode ser desfeito após a exclusão)';

  @override
  String get draft_cleared_success => 'Rascunho limpo com sucesso';

  @override
  String get login_required_for_studio =>
      'Faça login primeiro para entrar no estúdio!';

  @override
  String get my_secret_studio_title => 'Meu Estúdio Secreto';

  @override
  String get create_new_character_btn => 'Criar Novo Personagem';

  @override
  String get unnamed_draft => 'Rascunho sem nome';

  @override
  String get click_to_edit_story =>
      'Clique para continuar editando a história dele...';

  @override
  String get label_draft => 'Rascunho';

  @override
  String get studio_empty_title => 'O estúdio está vazio no momento';

  @override
  String get studio_empty_subtitle =>
      'Clique no canto inferior para começar a criar seu primeiro personagem!';

  @override
  String get common_no_changes => 'Nenhuma alteração';

  @override
  String get moment_updated_success => 'Publicação atualizada!';

  @override
  String common_save_failed(String error) {
    return 'Falha ao salvar: $error';
  }

  @override
  String get moment_edit_title => 'Editar publicação';

  @override
  String get action_change_image => 'Alterar imagem';

  @override
  String get action_remove_image => 'Remover imagem';

  @override
  String get moment_delete_confirm_title =>
      'Tem certeza de que deseja excluir esta publicação?';

  @override
  String get moment_delete_confirm_content =>
      'Depois de excluída, esta memória dos Momentos desaparecerá!';

  @override
  String get action_confirm_delete => 'Confirmar Exclusão';

  @override
  String get friend_unknown => 'Um amigo';

  @override
  String moment_like_yours(String nickname) {
    return '$nickname curtiu sua publicação!';
  }

  @override
  String moment_like_others(String nickname, String authorName) {
    return '$nickname acha que $authorName é charmoso(a) e deixou uma curtida!';
  }

  @override
  String get moment_like_success => 'Seu batimento cardíaco foi entregue!';

  @override
  String get moment_notification_new_like => 'Nova Curtida!';

  @override
  String moment_mention_mail_body(String nickname, String name) {
    return '$nickname mencionou @$name em uma publicação!';
  }

  @override
  String get moment_detail_title => 'Detalhes da Publicação';

  @override
  String get moment_not_found => 'Esta publicação parece ter desaparecido...';

  @override
  String get moment_comment_title => 'Comentários dos Momentos';

  @override
  String get moment_comment_empty =>
      'Ainda não há comentários, seja a primeira a responder!';

  @override
  String moment_replying_to(String name) {
    return 'Respondendo a @$name';
  }

  @override
  String moment_reply_hint(String name) {
    return 'Responder a @$name...';
  }

  @override
  String get moment_leave_comment_hint => 'Deixe sua resposta...';

  @override
  String get moment_delete_permanent_confirm =>
      'Esta publicação será excluída permanentemente. Você tem certeza?';

  @override
  String get moment_action_delete => 'Excluir Publicação';

  @override
  String get moment_action_report => 'Denunciar esta publicação';

  @override
  String get moment_action_share => 'Compartilhar esta publicação';

  @override
  String get moment_forward_hint =>
      'Encaminhar esta publicação para um personagem...';

  @override
  String moment_reply_private(String name) {
    return 'Responder por mensagem privada para $name';
  }

  @override
  String moment_go_to_chat_msg(String name) {
    return 'Vamos conversar com $name sobre esta publicação!';
  }

  @override
  String get moment_share_to_apps => 'Compartilhar em outros aplicativos';

  @override
  String moment_likes_label(String count) {
    return '$count Folhas';
  }

  @override
  String moment_external_share_content(
      String appName, String author, String content, String appLink) {
    return '【$appName】Venha ver a publicação de $author: $content\n\nBaixe agora e comece seus momentos exclusivos: $appLink';
  }

  @override
  String get moment_forward_title =>
      'Encaminhar para o personagem com quem está conversando';

  @override
  String get moment_forward_empty_state =>
      'Você ainda não tem conversas ativas!\nVá ao Saguão para encontrar alguém especial';

  @override
  String moment_forward_template(String author, String content) {
    return '【Encaminhou uma publicação】\nAutor: $author\nConteúdo: $content';
  }

  @override
  String moment_forward_success(String name) {
    return 'Compartilhado discretamente com $name!';
  }

  @override
  String get action_send => 'Enviar';

  @override
  String get memo_delete_confirm =>
      'Tem certeza de que deseja excluir esta nota? Esta ação não pode ser desfeita.';

  @override
  String get memo_add_title => 'Adicionar Nota';

  @override
  String get memo_edit_title => 'Editar Nota';

  @override
  String memo_hint_text(String name) {
    return 'O que você gostaria de anotar sobre $name?';
  }

  @override
  String get memo_label_reminder_date => 'Data do Lembrete:';

  @override
  String get memo_action_save => 'Salvar Nota';

  @override
  String get memo_error_empty_content => 'O conteúdo não pode estar vazio!';

  @override
  String memo_list_title(String name) {
    return 'Notas com $name';
  }

  @override
  String get memo_empty_state =>
      'Ainda não há notas!\nClique no canto superior direito para adicionar uma!';

  @override
  String memo_reminder_date_display(String date) {
    return 'Data do Lembrete: $date';
  }

  @override
  String get daily_gift_title => 'Presente Diário do Tempo';

  @override
  String daily_login_welcome(String appName, String amount) {
    return 'Bem-vindo(a) de volta ao $appName!\nFaça o check-in hoje para resgatar $amount pontos de Linguagem das Flores.';
  }

  @override
  String get title_daily_check_in => 'Check-in Diário';

  @override
  String success_claim_reward(String amount) {
    return 'Resgatou $amount pontos de Linguagem das Flores com sucesso!';
  }

  @override
  String get error_claim_failed =>
      'Falha no resgate, verifique sua conexão e tente novamente.';

  @override
  String get action_claim_now => 'Resgatar Agora';

  @override
  String get common_or => 'ou';

  @override
  String get title_language_settings => 'Configurações de Idioma';

  @override
  String get app_name => 'Lianlian Shiguang';

  @override
  String get login_slogan => 'Comece seus momentos exclusivos';

  @override
  String get login_with_google => 'Entrar com o Google';

  @override
  String get login_with_apple => 'Entrar com a Apple';

  @override
  String get login_with_facebook => 'Entrar com o Facebook';

  @override
  String get login_with_email => 'Entrar com a conta Lianlian (E-mail)';

  @override
  String get title_contact_us_heading =>
      'Nós valorizamos muito suas sugestões!';

  @override
  String get desc_contact_us_body =>
      'Por favor, escreva suas ideias aqui para nos ajudar a melhorar o jogo.';

  @override
  String get error_feedback_empty =>
      'O conteúdo da sugestão não pode estar vazio!';

  @override
  String get email_subject_feedback =>
      'Lianlian Shiguang - Feedback dos Jogadores';

  @override
  String get msg_email_app_not_found_copied =>
      'Não foi possível abrir o aplicativo de e-mail automaticamente. O e-mail oficial foi copiado para você!';

  @override
  String get title_contact_us => 'Fale Conosco';

  @override
  String get desc_contact_us =>
      'Nós valorizamos muito suas sugestões!\nPor favor, escreva suas ideias aqui para nos ajudar a melhorar o jogo.';

  @override
  String get hint_enter_feedback => 'Por favor, insira sua sugestão aqui...';

  @override
  String get action_send_via_email => 'Enviar por E-mail';

  @override
  String get error_email_password_empty =>
      'O e-mail e a senha não podem ficar em branco!';

  @override
  String get auth_error_default =>
      'Ocorreu um erro, tente novamente mais tarde.';

  @override
  String get auth_error_user_not_found =>
      'Este e-mail não foi encontrado, por favor registre-se primeiro!';

  @override
  String get auth_error_wrong_password => 'Senha incorreta, tente novamente!';

  @override
  String get auth_error_email_in_use =>
      'Este e-mail já está registrado! Por favor, faça login diretamente.';

  @override
  String get auth_error_weak_password =>
      'A senha é muito fraca, digite pelo menos 6 caracteres!';

  @override
  String get auth_error_invalid_email => 'Formato de e-mail inválido!';

  @override
  String get title_welcome_back => 'Bem-vindo(a) de volta';

  @override
  String get title_register_account => 'Registrar conta exclusiva';

  @override
  String get label_email => 'E-mail';

  @override
  String get label_password => 'Senha';

  @override
  String get action_login => 'Entrar';

  @override
  String get action_register => 'Registrar';

  @override
  String get prompt_no_account =>
      'Ainda não tem uma conta? Clique aqui para se registrar';

  @override
  String get prompt_has_account => 'Já tem uma conta? Clique aqui para entrar';

  @override
  String get error_nickname_empty => 'O apelido não pode ficar em branco!';

  @override
  String get profile_saved_success => 'Perfil salvo!';

  @override
  String get error_id_empty => 'O ID não pode ficar em branco!';

  @override
  String get error_id_too_long =>
      'O comprimento do ID não pode exceder 10 caracteres!';

  @override
  String get error_id_already_used =>
      'Este ID já está em uso, por favor escolha outro!';

  @override
  String profile_save_failed(String error) {
    return 'Falha ao salvar: $error';
  }

  @override
  String get draft_saved_success_msg =>
      'Entendido! Salvo nos rascunhos para você, volte e edite a qualquer momento!';

  @override
  String get dialog_reminder_title => 'Lembrete';

  @override
  String get warning_id_not_edited =>
      'O ID exclusivo ainda não foi editado. Tem certeza de que deseja salvar agora?';

  @override
  String get action_continue_editing => 'Continuar editando';

  @override
  String get action_edit_later => 'Editar mais tarde';

  @override
  String get action_edit_later_short => 'Editar depois';

  @override
  String get action_cancel_changes => 'Cancelar alterações';

  @override
  String get error_birthdate_locked =>
      'A data de nascimento foi definida e não pode ser alterada!';

  @override
  String get action_select_avatar => 'Selecionar avatar';

  @override
  String get action_choose_from_gallery => 'Escolher da galeria';

  @override
  String get title_adjust_avatar => 'Ajustar seu avatar';

  @override
  String get avatar_updated_success => 'Avatar atualizado para você';

  @override
  String get title_create_profile => 'Crie seu perfil';

  @override
  String get title_edit_profile => 'Editar perfil';

  @override
  String get label_your_nickname => 'Seu apelido';

  @override
  String get label_player_exclusive_id => 'ID exclusivo de jogador';

  @override
  String get msg_id_locked =>
      'O ID está bloqueado e não pode ser alterado novamente.';

  @override
  String get msg_id_change_chance =>
      'Você tem uma chance gratuita de alterar seu ID.';

  @override
  String get action_select_birthdate =>
      'Por favor, selecione a data de nascimento';

  @override
  String label_birthdate(String date) {
    return 'Data de nascimento: $date';
  }

  @override
  String get msg_birthdate_immutable =>
      'O aniversário não pode ser alterado depois de definido';

  @override
  String get action_start_journey => 'Iniciar a jornada';

  @override
  String get action_add_image => 'Adicionar imagem';

  @override
  String moment_like_self(String nickname) {
    return '$nickname curtiu sua publicação!';
  }

  @override
  String moment_like_other(String nickname, String authorName) {
    return '$nickname acha que $authorName é charmoso(a) e deixou uma curtida!';
  }

  @override
  String get task_social_tour_complete =>
      'Missão de Tour Social concluída! Lembre-se de resgatar suas flores!';

  @override
  String get wall_title_shiguang => 'Mural ShiGuang';

  @override
  String get wall_tab_explore => 'Explorar';

  @override
  String get wall_tab_exclusive => 'Exclusivo';

  @override
  String get more_options => 'Mais Opções';

  @override
  String get delete_warning =>
      'Após a exclusão, a postagem não poderá ser recuperada';

  @override
  String get delete_success => 'Excluído com sucesso';

  @override
  String get notification_new_comment => 'Novo comentário!';

  @override
  String notification_like_from_sender(String senderName) {
    return '$senderName curtiu sua publicação!';
  }

  @override
  String get empty_public_moments_prompt =>
      'Atualmente está vazio,\nvá publicar sua primeira postagem pública!';

  @override
  String get empty_private_moments_prompt =>
      'Ainda não há momentos no círculo de amigos,\nvá criar memórias com ele!';

  @override
  String get profile_archived_or_deleted_message =>
      'Este arquivo de alma foi arquivado pelo criador, definido como privado ou desapareceu no fluxo do tempo...\n\nTalvez em um universo paralelo, vocês tenham a chance de se encontrar novamente.';

  @override
  String get leave_silently => 'Sair silenciosamente';

  @override
  String get character_post_schedule =>
      'Agendamento de Postagens de Personagens';

  @override
  String get creator_self => 'Criador(a) próprio(a)';

  @override
  String get post_identity_prompt => 'Com qual identidade você postará hoje?';

  @override
  String get identity_creator => 'Identidade de Criador';

  @override
  String get identity_character => 'Identidade de Personagem';

  @override
  String get decide_post_time_prompt =>
      'Ajude-os a decidir o horário da postagem!';

  @override
  String get auto_post_schedule_hint =>
      'Quando ativado, as postagens diárias serão publicadas automaticamente no horário especificado\n( Dica: Defina horários quebrados para parecer mais humano!)';

  @override
  String get no_characters_created_yet =>
      'Você ainda não criou nenhum personagem!';

  @override
  String time_hour(String hour) {
    return '$hour horas';
  }

  @override
  String time_minute(String minute) {
    return '$minute minutos';
  }

  @override
  String get empty_public_moments_short => 'Ainda não há postagens públicas';

  @override
  String get empty_private_moments_short =>
      'O círculo de amigos ainda está silencioso';

  @override
  String get my_created_characters => 'Meus Personagens Criados';

  @override
  String get no_characters_yet => 'Nenhum personagem criado ainda';

  @override
  String play_count_display(int count) {
    return 'Número de jogadas: $count';
  }

  @override
  String care_calendar_title(String characterName) {
    return 'Calendário de Cuidados de $characterName';
  }

  @override
  String get care_calendar_greeting => 'Como você está se sentindo hoje?';

  @override
  String get care_calendar_save_btn =>
      'Salve o registro, deixe ele cuidar de você';

  @override
  String get care_calendar_delete_confirm => 'Deseja excluir este registro?';

  @override
  String care_calendar_save_success(String characterName) {
    return '$characterName: \"Eu anotei tudo. Estes dias foram difíceis para você, mas eu sempre estarei ao seu lado.\"';
  }

  @override
  String get daily_gift_success => 'Presente diário resgatado com sucesso!';

  @override
  String get check_in_fail_network =>
      'Falha no check-in, verifique sua conexão de rede';

  @override
  String task_completed(String taskName) {
    return 'Tarefa concluída: $taskName';
  }

  @override
  String task_reward_claimed(String taskName, String rewardAmount) {
    return 'Resgatou $rewardAmount Flores de \"$taskName\" com sucesso!';
  }

  @override
  String claim_failed_error(String e) {
    return 'Falha no resgate: $e';
  }

  @override
  String get tab_heartbeat_diary => 'Diário de Batimentos';

  @override
  String get tab_daily_chit_chat => 'Bate-papo Diário';

  @override
  String get task_desc_chat_3_times =>
      'Converse 3 vezes com um personagem no Modo Cotidiano';

  @override
  String get tab_story_progression => 'Progressão da História';

  @override
  String get task_desc_story_1_time => 'Conclua 1 interação no modo história';

  @override
  String get tab_social_tour => 'Tour Social';

  @override
  String get task_like_three_moments => 'Curta 3 Momentos para obter Folhas';

  @override
  String get btn_claimed => 'Resgatado';

  @override
  String get btn_claim => 'Resgatar';

  @override
  String get btn_incomplete => 'Incompleto';

  @override
  String get network_unstable_retry =>
      'Conexão de rede instável, tente novamente mais tarde';

  @override
  String get title_time_travel => 'Viagem no Tempo';

  @override
  String get select_chat_mode => 'Selecionar Modo de Chat';

  @override
  String get mode_chat => 'Chat';

  @override
  String get mode_daily_desc => 'Bate-papo casual para manter o vínculo';

  @override
  String get mode_story_desc =>
      'Mergulhe na história para uma experiência imersiva';

  @override
  String get greeting_hello => 'Olá!';

  @override
  String get greeting_default_daily => 'Está me procurando?';

  @override
  String get title_personal_homepage => 'Página Pessoal';

  @override
  String get title_time_letters => 'Cartas do Tempo';

  @override
  String get status_signed_in_today => 'Check-in feito hoje';

  @override
  String get status_signing_in => 'Fazendo check-in...';

  @override
  String get status_daily_sign_in => 'Check-in Diário (+10 Flores)';

  @override
  String get toast_id_copied => 'ID copiado!';

  @override
  String get hint_click_avatar_to_edit =>
      'Clique no avatar para editar o perfil';

  @override
  String get title_my_friends => 'Meus Amigos';

  @override
  String get action_show_all => 'Mostrar Tudo';

  @override
  String get empty_no_characters_created =>
      'Você ainda não criou nenhum personagem.';

  @override
  String get common_close => 'Fechar';

  @override
  String get search_companion_title => 'Buscar Companheiro ShiGuang';

  @override
  String get search_name_placeholder => 'Digite o nome dele...';

  @override
  String get search_no_match_hint =>
      'Personagem não encontrado, tentar outro nome?';

  @override
  String character_info_full(String age, String occupation) {
    return '$age anos | $occupation';
  }

  @override
  String character_info_age_only(String age) {
    return '$age anos';
  }

  @override
  String get empty_state_warmth =>
      'O calor residual do tempo e do espaço ainda permanece aqui...';

  @override
  String get error_login_required_add_friend =>
      'Por favor, faça login primeiro para adicionar amigos!';

  @override
  String get dialog_title_remove_friend => 'Confirmar Remoção de Amigo';

  @override
  String dialog_msg_remove_friend(String characterName) {
    return 'Tem certeza de que deseja remover $characterName da sua lista de amigos?';
  }

  @override
  String get action_remove => 'Remover';

  @override
  String snackbar_friend_removed(String characterName) {
    return '$characterName removido(a) dos amigos';
  }

  @override
  String get action_remove_friend => 'Remover Amigo';

  @override
  String get dialog_title_block => 'Confirmar Bloqueio';

  @override
  String dialog_msg_block(String characterName) {
    return 'Após bloquear, você não verá mais nenhuma informação sobre $characterName. Tem certeza de que deseja bloquear?';
  }

  @override
  String snackbar_blocked(String characterName) {
    return '$characterName foi bloqueado(a)';
  }

  @override
  String get action_block_character => 'Bloquear este personagem';

  @override
  String dialog_title_report(String characterName) {
    return 'Denunciar $characterName';
  }

  @override
  String get input_hint_report_reason =>
      'Por favor, insira o motivo da denúncia...';

  @override
  String get action_submit => 'Enviar';

  @override
  String get snackbar_report_success =>
      'Obrigado pela sua denúncia, vamos analisá-la o mais rápido possível.';

  @override
  String get snackbar_report_fail =>
      'Falha ao enviar, tente novamente mais tarde';

  @override
  String get action_report_character => 'Denunciar este personagem';

  @override
  String get title_meet_him => 'Encontre seu crush';

  @override
  String text_character_count(int count) {
    return 'Quantidade de personagens: $count';
  }

  @override
  String get msg_no_more_encounters_today => 'Por hoje é só de encontros!';

  @override
  String get msg_check_new_encounters =>
      'Volte para ver se há novos encontros!';

  @override
  String get action_refresh => 'Atualizar';

  @override
  String get tab_friends => 'Amigos';

  @override
  String get msg_mysterious_profile =>
      'Esta pessoa é muito misteriosa, não deixou nada...';

  @override
  String text_age_and_identities(String age, String identities) {
    return '$age anos | $identities';
  }

  @override
  String get snackbar_operation_failed =>
      'A operação falhou, tente novamente mais tarde';

  @override
  String get action_view_translation => 'Ver Tradução';

  @override
  String get label_translation_result => 'Resultado da Tradução:';

  @override
  String get errorWebPageUnavailable =>
      'Incapaz de abrir a página da web temporariamente, tente novamente mais tarde';

  @override
  String get resetAppearanceTitle => 'Redefinir aparência?';

  @override
  String get resetAppearanceWarning =>
      'Isso removerá a imagem de fundo e as cores que você escolheu cuidadosamente!';

  @override
  String get appearanceRestored => 'Aparência padrão restaurada';

  @override
  String get confirmReset => 'Confirmar Redefinição';

  @override
  String get resetToDefaultAppearance => 'Restaurar aparência padrão';

  @override
  String get clearCustomSettings =>
      'Limpar todas as cores e imagens de fundo personalizadas';

  @override
  String get contactUs => 'Fale Conosco';

  @override
  String get contactDescription =>
      'Sinta-se à vontade para compartilhar seus pensamentos ou relatar bugs';

  @override
  String get vibrationHapticTitle => 'Vibração de Batimentos';

  @override
  String get vibrationHapticDescription =>
      'Aciona a vibração do telefone quando o nível de afeto muda significativamente';

  @override
  String get splash_loading_universe =>
      'Despertando o universo de \'Lianlian ShiGuang\'...';

  @override
  String get shop_title => 'Loja de Flores';

  @override
  String get shop_current_points_label => 'Pontos de Flores atuais';

  @override
  String get shop_tab_top_up => 'Recarregar Pontos';

  @override
  String get shop_tab_history => 'Histórico de Transações';

  @override
  String get shop_empty_history => 'Ainda não há registros de flores!';

  @override
  String get shop_unknown_item => 'Item desconhecido';

  @override
  String get shop_first_purchase_bonus => '1ª compra +100%';

  @override
  String get story_summary_title => 'Nossa História';

  @override
  String get story_summary_empty_content => 'O conteúdo do resumo está vazio.';

  @override
  String get story_summary_deleted_toast => 'Esta memória foi removida';

  @override
  String story_summary_empty_list(String name) {
    return 'A história de vocês ainda não começou...\nConversem mais e deixem que $name\nescreva a primeira memória de vocês!';
  }

  @override
  String get gallery_photo_edit_title => 'Editar Configurações da Foto';

  @override
  String get gallery_photo_edit_desc => 'Nome/Descrição da Foto';

  @override
  String get gallery_photo_edit_req =>
      'Desbloquear Nível de Afeto (Defina como 0 para tornar foto de perfil)';

  @override
  String get reset_to_default => 'Redefinir para o Padrão';

  @override
  String get reset_bg_title => 'Restaurar Fundo Padrão';

  @override
  String get reset_bg_content =>
      'Tem certeza de que deseja cancelar a foto exclusiva e restaurar o fundo padrão do tema?';

  @override
  String get reset_bg_success => 'Restaurado para o fundo padrão';

  @override
  String get confirm_reset => 'Confirmar';

  @override
  String selectedMessagesCount(int count) {
    return '$count selecionados';
  }

  @override
  String get screenshotShare => 'Compartilhar captura';

  @override
  String exclusiveMomentsWith(String name) {
    return 'Momentos exclusivos com $name';
  }

  @override
  String get downloadToUnlock =>
      'Baixe \'Lianlian ShiGuang\' para desbloquear um romance exclusivo';

  @override
  String get exclusiveMomentsGenerated => 'Momentos exclusivos gerados';

  @override
  String get selectAgain => 'Selecionar novamente';

  @override
  String get downloadAndShare => 'Baixar e compartilhar';

  @override
  String inviteToMeet(String name) {
    return 'Venha para \'Lianlian ShiGuang\' e encontre seu $name!';
  }

  @override
  String get shop_log_monthly_card =>
      'Ativado: Contrato Estelar (Pontos instantâneos do cartão mensal)';

  @override
  String shop_log_top_up_double(int points) {
    return 'Recarga: $points pontos (inclui bônus de 100% na primeira compra)';
  }

  @override
  String shop_log_top_up_normal(int points) {
    return 'Recarga: $points pts';
  }

  @override
  String get shop_purchase_success_title => 'Compra realizada com sucesso!';

  @override
  String shop_purchase_success_body(int points) {
    return '$points pontos de flores foram adicionados.';
  }

  @override
  String get shop_purchase_success_double_bonus =>
      'Parabéns! Você desbloqueou um bônus de 100% na primeira compra!';

  @override
  String get shop_purchase_awesome => 'Incrível';

  @override
  String get shop_purchase_failed_title => 'Compra cancelada ou falhou';

  @override
  String shop_purchase_failed_body(String errorCode) {
    return 'Nenhuma cobrança foi feita.\n\n(Código de erro: $errorCode)';
  }

  @override
  String get shop_monthly_card_name => '【Lianlian ShiGuang: Contrato Estelar】';

  @override
  String shop_monthly_card_status_active(int days) {
    return 'Contrato ativo: $days dias restantes';
  }

  @override
  String get shop_monthly_card_status_inactive =>
      'Ative os bônus de luz estelar de 30 dias agora';

  @override
  String get shop_monthly_card_limit_reached => 'Limite atingido';

  @override
  String get shop_monthly_card_promo_desc =>
      'Ganhe 250 Flores instantaneamente, resgate 10 Flores diariamente';

  @override
  String get task_monthly_title => 'Contrato Estelar: Privilegio Diário';

  @override
  String get task_monthly_locked => 'Bloqueado';

  @override
  String get task_monthly_subtitle_active =>
      'Distribuição de benefícios exclusivos do Cartão Mensal';

  @override
  String get task_monthly_subtitle_inactive =>
      'Desbloqueie o Cartão Mensal 【Contrato Estelar】 para abrir esta missão ';

  @override
  String get task_monthly_log_name => 'Privilégio Diário do Cartão Mensal';

  @override
  String get profile_id_locked => 'ID exclusivo bloqueado';

  @override
  String get profile_copy_id => 'Clique para copiar o ID';

  @override
  String get referral_log_newbie_reward =>
      'Convite Estelar: Recompensa de Novo Usuário';

  @override
  String get referral_log_inviter_reward =>
      'Convite Estelar: Recompensa de Meta de Amigo';

  @override
  String get referral_success_title => 'Convite Estelar Desbloqueado!';

  @override
  String get referral_success_content =>
      'Parabéns! Você conversou profundamente com o personagem por 15 linhas com sucesso!\n\nA \'Recompensa de Novo Usuário: 50 Pontos\' foi entregue em sua conta, e seu amigo também recebeu uma recompensa de 50 pontos simultaneamente!';

  @override
  String get profile_referral_title => 'Convite Estelar';

  @override
  String get profile_referral_hint => 'Digite o código de convite do amigo';

  @override
  String get profile_referral_bind_btn => 'Vincular';

  @override
  String profile_referral_pending(Object id) {
    return 'Convite do jogador $id aceito\nConverse com o personagem por 15 linhas para desbloquear 50 Flores!';
  }

  @override
  String get profile_referral_err_self =>
      'Você não pode inserir seu próprio código de convite!';

  @override
  String get profile_referral_err_duplicate =>
      'Você já vinculou um código de convite!';

  @override
  String get profile_referral_err_not_found =>
      'Jogador não encontrado, por favor verifique o código de convite!';

  @override
  String get profile_referral_success =>
      'Vinculado com sucesso! Vá conversar com os personagens!';

  @override
  String get profile_referral_err_expired =>
      'Desculpe, o código de convite de novo usuário deve ser vinculado dentro de 3 dias após o registro!';

  @override
  String profile_share_message(String character, String code) {
    return 'Comecei uma jornada emocionante com $character em \'Lianlian ShiGuang\'! Baixe o aplicativo agora e insira o meu Código de Convite Estelar: 【$code】 na sua página de perfil. Nós dois ganharemos 50 Flores gratuitamente!\n\nLink para download:\nhttps://lianlianshiguang.web.app/download/';
  }

  @override
  String get chat_levelup_share_btn =>
      'Mostre este momento emocionante para seus amigos';

  @override
  String profile_my_invite_code_with_char(String character) {
    return 'Meu código de convite exclusivo (Favorito atual: $character)';
  }

  @override
  String get profile_send_invite_btn => 'Enviar Convite Estelar para os amigos';

  @override
  String get profile_fallback_character => 'Personagem Favorito';

  @override
  String get profile_copy_success =>
      'Código de convite copiado para a área de transferência!';

  @override
  String get profile_referral_rule_title => 'Regras do Convite Estelar';

  @override
  String get profile_referral_rule_receiver =>
      'Após vincular o código, basta conversar com qualquer personagem favorito por 15 linhas, e você e quem o convidou receberão simultaneamente uma recompensa de 50 Flores!\n\nNota: Insira o código de convite dentro de 3 days após o registro da conta para que seja válido.';

  @override
  String get profile_referral_rule_inviter =>
      'Convide novos amigos para baixar o aplicativo e inserir seu código de convite. Quando eles concluírem a vinculação dentro de 3 dias após o registro e conversarem com qualquer personagem por 15 linhas, ambos receberão uma recompensa de 50 Flores simultaneamente!';

  @override
  String get error_user_not_found =>
      'Usuário não encontrado, por favor faça login novamente';

  @override
  String get error_id_taken =>
      'Este ID já está em uso, por favor escolha outro!';

  @override
  String get error_id_taken_short => 'Este ID já está em uso!';

  @override
  String get shop_restocking => 'A loja está reabastecendo o estoque...';

  @override
  String get shop_preview_mode => 'Atualmente no Modo de Visualização da Loja';

  @override
  String get friendlyReminderTitle => 'Lembrete Gentil';

  @override
  String get editProfileHint =>
      'Certo! Se você quiser editar sua identidade, por favor clique em \'Perfil Shiguang\' dentro da nuvem no canto inferior esquerdo para preenchê-lo!';

  @override
  String get starlightContractTitle => 'Contrato de Luz Estelar Ativado';

  @override
  String get dailyLimitReachedPrefix => 'O limite de hoje foi esgotado!\n\n';

  @override
  String get monthlyPassExhausted =>
      'O limite do seu Cartão Mensal foi esgotado.';

  @override
  String get subscribeMonthlyPassPrompt =>
      'Ative o 【Cartão Mensal Lianlian】 para desfrutar de 20 chances de regeneração diariamente, fazendo com que cada resposta dele fique mais próxima do seu coração.';

  @override
  String get goToSubscribeButton => 'Ir para Ativar';

  @override
  String get profileUpdatedSuccess => 'Perfil Shiguang atualizado!';

  @override
  String get continueChatTitle => 'Continuar Conversa';

  @override
  String continueChatCostWarning(int cost) {
    return 'Permitir que ele continue consumirá $cost Flores\nTem certeza de que deseja continuar?';
  }

  @override
  String get dontShowAgainToday => 'Não mostrar novamente hoje';

  @override
  String get confirmContinue => 'Confirmar';

  @override
  String get hiddenPromptContinue => 'Por favor, continue';

  @override
  String confirmDeleteMessagesTitle(int count) {
    return 'Tem certeza de que deseja excluir estas $count mensagens?';
  }

  @override
  String regenerateButtonLabel(int current, int max) {
    return 'Regenerar ($current/$max)';
  }

  @override
  String get systemPreparingWait =>
      'O sistema ainda está se preparando, por favor aguarde...';

  @override
  String get noMessagesToRegenerate =>
      'Não há mensagens que possam ser regeneradas no momento!';

  @override
  String get continueButton => 'Continuar';

  @override
  String get creatorExclusive => 'Exclusivo do Criador';

  @override
  String ageAndOccupation(String age, String occupation) {
    return '$age anos | $occupation';
  }

  @override
  String get likesLabel => 'Gosta';

  @override
  String get dislikesLabel => 'Não gosta';

  @override
  String birthdayLabel(String birthday) {
    return 'Aniversário: $birthday';
  }

  @override
  String heightLabel(String height) {
    return 'Altura: $height cm';
  }

  @override
  String get backgroundStoryLabel => 'História de fundo';

  @override
  String get noneLabel => 'Nenhum';

  @override
  String flowerPointsCount(String points) {
    return '$points Flores';
  }

  @override
  String get passGuideTitle => 'Por que preciso do Cartão Mensal?';

  @override
  String get passGuideRegenerateTitle =>
      'Por que você precisa de \'Regenerar\'?';

  @override
  String get passGuideRegenerateContent =>
      'Às vezes, a IA pode agir como um pedaço de madeira insensível. Quando você se deparar com uma resposta insatisfatória, basta pressionar \'Regenerar\' para voltar no tempo! Você pode fazê-lo repensar as palavras até que ele diga aquela frase perfeita que fará seu coração disparar.';

  @override
  String get passGuideAffectionTitle =>
      'Para que serve o Impulso de Afinidade?';

  @override
  String get passGuideAffectionContent =>
      'No jogo, a afinidade é a única chave para desbloquear os \'segredos profundos\' e as \'fotos íntimas privadas\' dos personagens. O bônus de 20% permite que você entre no fundo do coração dele mais rápido do que qualquer outra pessoa.';

  @override
  String get passGuideUnlockButton => 'Fechar';

  @override
  String get pleaseWait => 'Por favor, aguarde';

  @override
  String get createNewProfileTitle => 'Criar Novo Perfil Shiguang';

  @override
  String get editProfileTitle => 'Editar Perfil Shiguang';

  @override
  String get profileEditDescription =>
      'Crie personalidades diferentes para que ele conheça uma versão diferente de você em universos paralelos!';

  @override
  String get profileNameLabel => 'Nome do Perfil (Visível apenas para você)';

  @override
  String get profileNameHint =>
      'Ex: Caloura da escola, CEO feminina autoritária';

  @override
  String get profileNicknameLabel => 'Nome / Apelido';

  @override
  String get profileNicknameHint => 'Ex: Sakura, Diretora Li';

  @override
  String get profileHeightLabel => 'Altura';

  @override
  String get profileHeightHint => 'Ex: 160cm';

  @override
  String get profileAppearanceLabel => 'Aparência';

  @override
  String get profileAppearanceHint =>
      'Ex: Cabelo longo e preto, gosta de usar vestidos';

  @override
  String get profileOccupationLabel => 'Profissão';

  @override
  String get profileOccupationHint => 'Ex: Pintora freelancer';

  @override
  String get profileIntroLabel => 'Personalidade e Auto-introdução';

  @override
  String get profileIntroHint => 'Ex: Um pouco distraída, adora comer doces...';

  @override
  String get profileNameEmptyWarning => 'Por favor, dê um nome a este perfil!';

  @override
  String profileSaveError(String error) {
    return 'Falha ao salvar: $error';
  }

  @override
  String get saveProfileButton => 'Salvar Perfil';

  @override
  String get fillLaterButton => 'Preencher Mais Tarde';

  @override
  String get exclusiveProfileTitle => 'Perfil Shiguang Exclusivo';

  @override
  String get profileSelectionDescription =>
      'Selecione a identidade que deseja usar para interagir com ele (lista compartilhada por personagem, no máximo 10)';

  @override
  String profileSwitchError(String error) {
    return 'Falha ao alternar: $error';
  }

  @override
  String get unnamedProfile => 'Perfil sem Nome';

  @override
  String get noOccupationYet => 'Profissão não preenchida';

  @override
  String get createNewProfileButton => 'Criar Novo Perfil Shiguang';

  @override
  String snackbar_friend_added(String characterName) {
    return '$characterName foi adicionado como amigo';
  }

  @override
  String reward_points_added(Object amount) {
    return '+$amount Flores';
  }

  @override
  String get task_reward_already_claimed =>
      'A recompensa desta missão já foi resgatada hoje';

  @override
  String get do_not_show_again_today => 'Não mostrar novamente hoje';

  @override
  String add_friend_success(String characterName) {
    return '$characterName foi adicionado como amigo com sucesso!';
  }

  @override
  String get chat_menu_aboutus => 'Sobre nós';

  @override
  String get about_us_empty_hint =>
      'Adicione memórias importantes / tramas no canto superior direito\npara caminharem juntos lado a lado em direção ao futuro';

  @override
  String get about_us_limit_error =>
      'As memórias exclusivas atingiram o limite de 10. Por favor, exclua as memórias antigas primeiro!';

  @override
  String get about_us_add_title => 'Adicionar memória exclusiva';

  @override
  String get about_us_field_title => 'Título';

  @override
  String get about_us_hint_title => 'Ex: Primeiro encontro';

  @override
  String get about_us_field_subtitle => 'Subtítulo';

  @override
  String get about_us_hint_subtitle => 'Ex: Início do verão de 2025';

  @override
  String get about_us_field_content => 'Conteúdo';

  @override
  String get about_us_hint_content =>
      'Escreva suas tramas importantes ou promessas...';

  @override
  String get about_us_add_button => 'Adicionar';

  @override
  String get about_us_delete_tooltip => 'Excluir esta memória';

  @override
  String get about_us_delete_title => 'Excluir memória';

  @override
  String get about_us_delete_confirm =>
      'Tem certeza de que deseja excluir esta memória? Não será possível recuperá-la após a exclusão!';

  @override
  String get about_us_delete_success => 'Memória excluída';

  @override
  String get pack_first_meet => 'Pacote de Primeiro Encontro';

  @override
  String get pack_crush => 'Pacote de Romance Ambíguo';

  @override
  String get pack_heartbeat => 'Pacote de Coração Pulsante';

  @override
  String get pack_passionate => 'Pacote de Amor Apaixonado';

  @override
  String get pack_soulmate => 'Pacote de Almas Gêmeas';

  @override
  String get pack_waiting => 'Pacote de Doce Espera';

  @override
  String get pack_trust => 'Pacote de Confiança';

  @override
  String get pack_iloveyou => 'Pacote de Eu Te Amo';

  @override
  String get pack_honeymoon => 'Pacote de Lua de Mel';

  @override
  String get pack_promise => 'Pacote de Compromisso';

  @override
  String get pack_companion => 'Pacote de Companheirismo';

  @override
  String get pack_deep_love => 'Pacote de Amor Profundo';

  @override
  String get pack_long_lasting => 'Pacote de Amor Duradouro';

  @override
  String get pack_the_one => 'Pacote de Único Amor';

  @override
  String get pack_beloved => 'Pacote de Amor Adorado';

  @override
  String get pack_lifetime => 'Pacote de Uma Vida Inteira';

  @override
  String get pack_vow => 'Pacote de Voto Sagrado';

  @override
  String get pack_eternal => 'Pacote de Amantes Eternos';

  @override
  String get pack_exclusive => 'Pacote exclusivo';

  @override
  String get monthly_privilege_reroll_title =>
      'Desbloquear \'Regenerar\' Exclusivo';

  @override
  String get monthly_privilege_reroll_desc =>
      'Até 20 chances de regeneração por dia, até que ele diga a frase que você mais deseja ouvir!';

  @override
  String get monthly_privilege_affinity_title => 'Aumento Rápido de Afinidade';

  @override
  String get monthly_privilege_affinity_desc =>
      'Bônus de 20% de afinidade nas interações, desbloqueie fotos privadas exclusivas e surpresas muito mais rápido!';

  @override
  String get monthly_manual_button => 'Por que preciso do Cartão Mensal?';

  @override
  String get nav_encounter => 'Encontro';

  @override
  String get nav_moments => 'Momentos';

  @override
  String get birthday_dialog_title => 'Surpresa de Aniversário';

  @override
  String get birthday_dialog_content =>
      'Hoje é o seu dia especial exclusivo!\n\nPor favor, aceite este presente:\nTodas as conversas de hoje são T.O.T.A.L.M.E.N.T.E G.R.Á.T.I.S!';

  @override
  String get birthday_dialog_button => 'Iniciar um Dia Romântico';

  @override
  String get about_us_edit_title => 'Editar Memória';

  @override
  String get about_us_edit_confirm => 'Confirmar Alteração';

  @override
  String get save => 'Salvar';

  @override
  String get openSourceLicenses => 'Licenças de código aberto';

  @override
  String get openSourceLicensesDescription =>
      'Visualizar licenças de softwares de código aberto de terceiros';

  @override
  String get call_login_title => 'Login Necessário';

  @override
  String get call_login_content =>
      'Faça login para desbloquear a função exclusiva de chamada de voz!';

  @override
  String get cancel_later => 'Mais tarde';

  @override
  String get go_to_login => 'Ir para o Login';

  @override
  String get easter_egg_title => 'Easter Egg Oculto Descoberto';

  @override
  String easter_egg_content(String title) {
    return 'Você ativou \'$title\'.\n\nQuer usar esta trama especial?';
  }

  @override
  String get easter_egg_cancel => 'Não usar';

  @override
  String get easter_egg_confirm => 'Usar Easter Egg';

  @override
  String get common_update_success => 'Alterado com sucesso';

  @override
  String get common_update_failed_try_again =>
      'Falha na alteração. Por favor, tente novamente mais tarde';

  @override
  String get no_voice_available => 'Nenhum áudio disponível no momento';

  @override
  String get gift_insufficient_title => 'Saldo Insuficiente';

  @override
  String get gift_insufficient_prompt =>
      'Gostaria de ir obter mais Moedas Fanhua?';

  @override
  String get not_now => 'Agora não';

  @override
  String get go_to_get => 'Ir Obter';

  @override
  String get status_published => 'Publicado';

  @override
  String get monthly_card_success_title =>
      'Cartão Mensal Premium Desbloqueado com Sucesso!';

  @override
  String get monthly_card_success_subtitle =>
      'Obrigado por sua assinatura! Seus privilégios exclusivos já estão ativos:';

  @override
  String get monthly_card_perk_1 =>
      'Receba instantaneamente 250 Flores do Tempo';

  @override
  String get monthly_card_perk_2 =>
      'Resgate 10 Flores do Tempo adicionais no login diário';

  @override
  String get monthly_card_perk_3 =>
      'Desbloqueie o limite exclusivo de interações de afinidade';

  @override
  String get monthly_card_start_perks => 'Começar a Aproveitar os Privilégios';

  @override
  String get tip_post_like =>
      'Depois de curtir, você pode ver em\nConteúdo Curtido';

  @override
  String get tip_post_bookmark =>
      'Depois de salvar, você pode ver em\n\"Mis Favoritos\"';

  @override
  String get tip_time_echoes =>
      'Depois de deixar sua experiência\ncomentários flutuantes aparecerão durante a busca';

  @override
  String get tip_call_memory =>
      'Os áudios salvos após as chamadas\nficarão aqui!';

  @override
  String get tip_chat_notifications =>
      'Aqui você pode\nver as novas notificações';

  @override
  String get tip_moments_wall_menu =>
      'Toque aqui para agendar\nas postagens dos personagens';

  @override
  String get forgot_password => 'Esqueceu a senha?';

  @override
  String get forgot_password_empty_email =>
      'Por favor, insira o seu e-mail primeiro, depois toque em Esqueceu a senha';

  @override
  String get forgot_password_email_sent =>
      'O e-mail de redefinição de senha foi enviado, por favor, verifique sua caixa de entrada';

  @override
  String get forgot_password_error_default =>
      'Falha ao enviar o e-mail de redefinição de senha, por favor, tente novamente mais tarde';

  @override
  String get forgot_password_error_invalid_email =>
      'Formato de e-mail incorreto';

  @override
  String get forgot_password_error_user_not_found =>
      'Nenhuma conta foi encontrada com este e-mail';

  @override
  String forgot_password_error_with_message(String error) {
    return 'Falha ao enviar o e-mail de redefinição de senha: $error';
  }

  @override
  String get terms_not_accepted_toast =>
      'Por favor, leia e aceite os Termos de Uso e as Diretrizes da Comunidade primeiro';

  @override
  String get terms_content =>
      'Boas-vindas ao Lian Lian Shi Guang.\n\nAntes de utilizar este serviço, você deve concordar em cumprir estes Termos de Uso e as Diretrizes da Comunidade.\n\nVocê não deve fazer upload, criar, publicar ou transmitir qualquer conteúdo que seja ilegal, infrator, pornográfico, com nudez, violento, de ódio, assediador, abusivo, fraudulento, spam ou outro conteúdo que seja ultrajante, ofensivo ou que prejudique os direitos alheios.\n\nO Lian Lian Shi Guang adota uma política de tolerância zero contra conteúdos inadequados e comportamentos abusivos. Se um usuário violar as normas, poderemos remover o conteúdo relevante, restringir funcionalidades, suspender ou encerrar a conta.\n\nOs usuários podem denunciar conteúdos inadequados ou usuários abusivos por meio das ferramentas nativas de denúncia e bloqueio integradas no App.';

  @override
  String get community_rules_title => 'Diretrizes da Comunidade';

  @override
  String get community_rules_content =>
      'O Lian Lian Shi Guang deseja oferecer um ambiente de interação seguro, amigável e que respeite os criadores e usuários.\n\nNão permitimos os seguintes conteúdos ou comportamentos:\n1. Nudez, conteúdo pornográfico ou insinuações sexuais inadequadas\n2. Assédio, abuso, bullying ou ameaças a terceiros\n3. Ódio, discriminação ou incitação à violência\n4. Conteúdo sangrento, violento ou com comportamentos perigosos\n5. Violação de direitos autorais, direitos de imagem ou outros direitos de terceiros\n6. Mensagens indesejadas (spam), golpes ou condutas maliciosas\n7. Outros conteúdos ultrajantes ou inadequados para exibição pública\n\nOs usuários podem denunciar conteúdos inadequados e também bloquear usuários abusivos. Após o bloqueio, o conteúdo desse usuário não será mais exibido em sua tela.';

  @override
  String get block_self_error =>
      'Você não pode bloquear o seu próprio conteúdo';

  @override
  String get block_user_title => 'Bloquear este usuário?';

  @override
  String get block_user_content =>
      'Após o bloqueio, você não verá mais os conteúdos publicados por este usuário.\nNós também seremos notificados e realizaremos uma revisão.';

  @override
  String get block_user_success =>
      'Este usuário foi bloqueado, o conteúdo relacionado foi removido do seu Mural';

  @override
  String get block_user_failed =>
      'Falha ao bloquear. Por favor, tente novamente mais tarde';

  @override
  String get terms_checkbox_read_agree => 'Eu li e concordo com os';

  @override
  String get terms_checkbox_terms => '《Termos de Uso》';

  @override
  String get terms_checkbox_and => 'e';

  @override
  String get terms_checkbox_rules => '《Diretrizes da Comunidade》';

  @override
  String get hidden_moments => 'Momentos Ocultos';

  @override
  String get hide_moment_title => 'Ocultar este Momento?';

  @override
  String get hide_moment_content =>
      'Após ocultar, esta postagem não aparecerá mais no seu Mural.';

  @override
  String get hide => 'Ocultar';

  @override
  String get hide_moment_success => 'Este momento foi ocultado';

  @override
  String get hide_moment_failed =>
      'Falha ao ocultar. Por favor, tente novamente mais tarde';

  @override
  String get block_character_not_found =>
      'Dados do personagem não encontrados. Não é possível bloquear';

  @override
  String get block_character_title => 'Bloquear este personagem?';

  @override
  String block_character_content(String authorName) {
    return 'Após o bloqueio, você não verá mais os momentos publicados por \"$authorName\". Se este conteúdo violar as normas, nós também seremos notificados e realizaremos uma revisão.';
  }

  @override
  String block_character_success(String authorName) {
    return '\"$authorName\" foi bloqueado, os momentos relacionados foram ocultados';
  }

  @override
  String get block_character_failed =>
      'Falha ao bloquear. Por favor, tente novamente mais tarde';

  @override
  String get hidden_moments_title => 'Detik Tersembunyi';

  @override
  String get hidden_moments_empty => 'Tiada detik tersembunyi buat masa ini';

  @override
  String get hidden_moments_load_failed => 'Gagal memuatkan detik tersembunyi';

  @override
  String get hidden_moment_unknown_author => 'Karakter Tidak Dikenali';

  @override
  String get hidden_moment_no_preview =>
      'Tiada kandungan pratinjau untuk detik ini';

  @override
  String get unhide_moment_title => 'Batalkan Sembunyi?';

  @override
  String get unhide_moment_content =>
      'Selepas dibatalkan, jika siaran ini masih ada, ia mungkin akan dipaparkan semula pada Dinding Kenangan awak pada masa hadapan.';

  @override
  String get unhide_moment_action => 'Batalkan Sembunyi';

  @override
  String get unhide_moment_success => 'Telah batal disembunyikan';

  @override
  String get report_moment_title => 'Denunciar este Momento';

  @override
  String get report_moment_content =>
      'Tem certeza de que deseja denunciar este momento para a equipe de administração? Conteúdos maliciosos serão ocultados ou excluídos.';

  @override
  String get report_confirm_button => 'Confirmar Denúncia';

  @override
  String get report_success_message =>
      'Sua denúncia foi recebida. A equipe de revisão analisará e tomará as providências o mais rápido possível.';

  @override
  String get accountDeletionSubmittedTitle =>
      'Solicitação de exclusão de conta enviada';

  @override
  String get accountDeletionSubmittedContent =>
      'Tudo certo! Manteremos um período de carência de 3 dias para a sua conta.\n\nSe desejar cancelar a exclusão, basta fazer login novamente dentro do prazo para restaurar sua conta.';

  @override
  String get restoreAccountDialogTitle => 'Solicitação de exclusão de conta';

  @override
  String get restoreAccountDialogContent =>
      'Sua conta está atualmente aguardando a exclusão.\n\nSe continuar com o login, a solicitação de exclusão será cancelada e sua conta será restaurada.';

  @override
  String get cancelLoginButton => 'Cancelar login';

  @override
  String get restoreAccountButton => 'Restaurar conta';

  @override
  String get voice_preview => 'Reproduzir Áudio';

  @override
  String get voice_preview_failed => 'Falha ao reproducir o áudio';

  @override
  String get characterBannerSectionTitle => 'Banner da página do personagem';

  @override
  String get characterBannerDescription => 'Descrição do banner';

  @override
  String get characterBannerRemove => 'Remover';

  @override
  String get characterBannerSelect => 'Selecionar imagem do banner';

  @override
  String get characterBannerChange => 'Alterar imagem do banner';

  @override
  String get characterBannerSpecs =>
      'Proporção recomendada 16:9, resolução recomendada 1920 × 1080';

  @override
  String get characterBannerDefaultHint =>
      'Se não for definido, a página inicial usará automaticamente a imagem principal do personagem.';

  @override
  String get characterBannerHelpContent =>
      'O banner é exibido na grande área horizontal da página do personagem.\n\nRecomenda-se usar uma imagem horizontal de 16:9, como 1920 × 1080.\n\nPosicione os rostos e elementos principais no centro para evitar cortes em diferentes tamanhos de tela.\n\nSe nenhum banner for configurado, o sistema usará automaticamente a imagem principal do personagem.';

  @override
  String get first_meeting_title => 'Primeiro encontro';

  @override
  String get common_delete_network_failed =>
      'Falha ao excluir. Verifique sua conexão de rede e tente novamente';

  @override
  String get common_operation_failed_retry =>
      'A operação falhou. Por favor, tente novamente mais tarde';

  @override
  String exclusive_photo_number(int number) {
    return 'Foto exclusiva $number';
  }

  @override
  String get unlock_after_affection_increase =>
      'Desbloqueia ao aumentar o Nível de Afinidade';

  @override
  String get first_meeting_empty => 'Primeiro encontro, ainda por começar...';

  @override
  String photo_load_failed(String error) {
    return 'Falha ao carregar a foto: $error';
  }

  @override
  String get add_friend_failed_retry =>
      'Falha ao adicionar amigo. Por favor, tente novamente mais tarde.';

  @override
  String get remove_friend => 'Remover amigo';

  @override
  String get report_character => 'Denunciar personagem';

  @override
  String get block_character => 'Bloquear personagem';

  @override
  String get daily_encounter => 'Encontro diário';

  @override
  String get discovery_hall => 'Saguão de exploração';

  @override
  String get latest_recommendation => 'Últimas recomendações';

  @override
  String get popular_ranking => 'Ranking de popularidade';

  @override
  String get character_features => 'Traços do personagem';

  @override
  String get featured_new_star => 'Estrela em ascensão · Recomendado';

  @override
  String get recently_added_characters =>
      'Personagens adicionados recentemente';

  @override
  String get no_tag_data => 'Nenhum dado de tag disponível no momento~';

  @override
  String get no_character_with_tag =>
      'Nenhum personagem encontrado com esta tag';

  @override
  String get voice_search_failed_retry =>
      'Falha ao buscar áudio. Por favor, tente novamente';

  @override
  String get voice_search_incomplete_retry =>
      'Busca incompleta. Por favor, tente novamente mais tarde';

  @override
  String get voice_data_incomplete => 'Os dados de áudio estão incompletos';

  @override
  String get voice_generation_failed_retry =>
      'Falha ao gerar áudio. Por favor, tente novamente mais tarde';

  @override
  String get voice_playback_failed_retry =>
      'Falha ao reproduzir áudio. Por favor, tente novamente';

  @override
  String get selected_voice_data_incomplete =>
      'Os dados do áudio selecionado estão incompletos';

  @override
  String get private_voice_user_not_found =>
      'Usuário não encontrado. Não é possível atualizar o áudio do personagem privado';

  @override
  String get voice_selected_character_save_failed =>
      'Áudio selecionado, mas falha ao salvar os dados do personagem';

  @override
  String get voice_binding_failed => 'Falha ao vincular o áudio';

  @override
  String get play_voice_tooltip => 'Reproduzir Áudio';

  @override
  String get avatar_label => 'Foto de Perfil';

  @override
  String get message_preview_image => '[Imagem]';

  @override
  String get message_preview_recording => '[Gravação]';

  @override
  String get message_preview_voice => '[Mensagem de Áudio]';

  @override
  String get send_failed_retry =>
      'Falha ao enviar. Por favor, tente novamente mais tarde';

  @override
  String get media_upload_failed_retry =>
      'Falha no upload da mídia. Por favor, tente novamente';

  @override
  String get ai_thinking_too_long =>
      'Ele parece estar pensativo. Por favor, tente novamente mais tarde...';

  @override
  String get ai_reply_in_progress =>
      'Ele está respondendo. Aguarde um momento e não reenvie';

  @override
  String get ai_response_blocked =>
      'Os pensamentos dele foram interrompidos. Tente usar palavras mais suaves!';

  @override
  String get microphone_permission_required =>
      'É necessária permissão de microfone para gravar';

  @override
  String get no_recording_to_send => 'Nenhuma gravação disponível para enviar';

  @override
  String get voice_uploading => 'Enviando mensagem de áudio...';

  @override
  String get change_watermark_color => 'Alterar cor da marca d\'água';

  @override
  String get other_party_typing => 'A outra pessoa está digitando...';

  @override
  String get chat_input_hint => 'Digite uma mensagem...';

  @override
  String get regenerate_sync_failed =>
      'Falha ao sincronizar a contagem de regenerações. Tente novamente';

  @override
  String get creator_public_works => 'Obras públicas';

  @override
  String get creator_received_likes => 'Curtidas recebidas';

  @override
  String get about_me => 'Sobre mim';

  @override
  String get moment_input_hint => 'Compartilhe seus sentimentos...';

  @override
  String character_play_count(int count) {
    return 'Partidas: $count';
  }

  @override
  String tag_page_title(String tag) {
    return 'Tag: #$tag';
  }

  @override
  String voice_preview_failed_detail(String code, String message) {
    return 'Falha na prévia do áudio: $code $message';
  }

  @override
  String messages_deleted_success(int count) {
    return '$count mensagens excluídas com sucesso';
  }

  @override
  String creator_work_load_failed(String error) {
    return 'Falha ao carregar as obras: $error';
  }

  @override
  String age_years_old(String age) {
    return '$age anos';
  }

  @override
  String deleteFailedMessage(String error) {
    return 'Falha ao excluir: $error';
  }

  @override
  String loadCharacterDataFailed(String error) {
    return 'Falha ao carregar os dados do personagem: $error';
  }

  @override
  String get draftAvatarLoadFailed => 'Falha ao carregar a foto do rascunho:';

  @override
  String get unnamedCreator => 'Criador sem nome';

  @override
  String get profileNotYetFilled => 'Biografia ainda não preenchida';

  @override
  String get reportImageSizeLimit =>
      'O tamanho da imagem não pode exceder 10 MB';

  @override
  String reportImageSelectFailed(String error) {
    return 'Falha ao selecionar a imagem da denúncia: $error';
  }

  @override
  String get reportImageCannotSelect =>
      'Não foi possível selecionar a imagem. Tente novamente mais tarde';

  @override
  String get reportLoginRequired => 'Faça login antes de enviar uma denúncia';

  @override
  String get reportAnonymousPlayer => 'Jogador Anônimo';

  @override
  String get reportSendSuccess =>
      'Denúncia enviada com sucesso. Obrigado pelo feedback!';

  @override
  String reportSendFailed(String error) {
    return 'Falha ao enviar a denúncia do jogador: $error';
  }

  @override
  String get reportNetworkFailed =>
      'Falha ao enviar. Verifique sua conexão e tente novamente';

  @override
  String get reportAttachImageLabel => 'Anexar Imagem (Opcional)';

  @override
  String get reportAttachImageHint =>
      'Ao denunciar bugs ou moedas ausentes, anexar capturas de tela ajuda nossa equipe a verificar o problema mais rápido.';

  @override
  String get reportOpeningAlbum => 'Abrindo galeria de fotos...';

  @override
  String get reportSelectFromAlbum => 'Selecionar da Galeria';

  @override
  String get reportSending => 'Enviando...';

  @override
  String get reportSubmit => 'Enviar Denúncia';

  @override
  String get reportRemoveImage => 'Remover Imagem';

  @override
  String get reportImageSelected => 'Imagem Selecionada';

  @override
  String get reportChangeImage => 'Alterar';

  @override
  String get reloadTranslation => 'Recarregar Tradução';

  @override
  String get guideNotAvailableInLanguage =>
      'O guia do jogo não está disponível neste idioma no momento; exibindo em chinês tradicional temporariamente.';

  @override
  String get clearSearch => 'Limpar busca';

  @override
  String get memoPermissionWarning =>
      'A permissão de notificação não está ativada. O lembrete será salvo, mas os avisos do sistema não serão exibidos.';

  @override
  String memoSavedWithNotification(String name) {
    return 'Lembrete salvo! $name avisará você!';
  }

  @override
  String get memoSavedNoPermission =>
      'Lembrete salvo, mas a permissão de notificação não está ativada.';

  @override
  String memoUpdatedWithNotification(String name) {
    return 'Lembrete atualizado! $name avisará você!';
  }

  @override
  String get memoUpdatedNoPermission =>
      'Lembrete atualizado, mas não há permissão de notificação no momento.';

  @override
  String dataLoadError(String error) {
    return 'Ocorreu um erro ao carregar os dados: $error';
  }

  @override
  String loadFailed(String error) {
    return 'Falha ao carregar: $error';
  }

  @override
  String get dateFormatMonthDay => 'd \'de\' MMM';

  @override
  String get timeFormatHourMinute => 'HH:mm';

  @override
  String get likeFeedPrompt => 'Gostou desta postagem? Envie um carinho!';

  @override
  String get saveFeedPocket =>
      'Guarde momentos especiais discretamente no seu bolso.';

  @override
  String get newComment => 'Novo comentário';

  @override
  String get someFriend => 'Um amigo';

  @override
  String get myBackpackAndPrivileges => 'Minha Mochila e Privilégios';

  @override
  String get currentRomanticBond => 'Vínculo romântico acumulado atual';

  @override
  String get physicalGiftBoxUnlockStatus =>
      'Status de desbloqueio da caixa de presente física:';

  @override
  String get topLovePhysicalVipBox =>
      'Caixa de Presente VIP Física Exclusiva [Amor Supremo]';

  @override
  String get physicalGiftBoxContents =>
      'Inclui: Carta manuscrita + Pelúcia do personagem + Carta de agradecimento oficial';

  @override
  String get modifyShippingAddress => 'Alterar endereço de entrega';

  @override
  String get addressUnlockedFillNow =>
      'Desbloqueado! Toque aqui para preencher os dados de envio';

  @override
  String get addressSuccessfullyRegistered =>
      'Seu endereço de entrega foi registrado com sucesso! Vamos preparar o envio o quanto antes!';

  @override
  String amountNeededForPhysicalPrize(String amount) {
    return 'Faltam apenas NT\$ $amount para desbloquear o grande prêmio físico!';
  }

  @override
  String get avatarFrameHint =>
      'Dica: Outras aparências digitais e molduras de perfil podem ser vistas e equipadas na Loja ou Configurações.';

  @override
  String get closeButton => 'Fechar';

  @override
  String get physicalGiftBoxUnlockTitle =>
      'Desbloqueio da Caixa de Presente Física [Amor Supremo]';

  @override
  String get physicalGiftBoxUnlockThanks =>
      'Obrigado por seu apoio incondicional ao Lian Lian Shi Guang!';

  @override
  String get physicalGiftBoxUnlockPrompt =>
      'Preencha os dados de entrega abaixo para enviarmos sua carta manuscrita e pelúcia do personagem:';

  @override
  String get recipientRealName => 'Nome completo do destinatário';

  @override
  String get contactPhone => 'Telefone de contato';

  @override
  String get fullShippingAddress => 'Endereço de entrega completo (com CEP)';

  @override
  String get desiredCharacterDollName =>
      'Nome do personagem da pelúcia desejada';

  @override
  String get characterNameExample => 'Ex.: Nome do personagem desejado';

  @override
  String get fillLater => 'Preencher depois';

  @override
  String get fillCompleteAddressAndRoleHint =>
      'Por favor, preencha todos os dados de entrega e o nome do personagem desejado!';

  @override
  String get shippingInfoSubmittedSuccess =>
      'Dados de entrega enviados com sucesso! Aguarde nossa surpresa física!';

  @override
  String get confirmSubmit => 'Confirmar e enviar';

  @override
  String get aboutMe => 'Sobre mim';

  @override
  String get myBackpack => 'Minha Mochila';

  @override
  String get ownerExclusiveArea => 'Área exclusiva do proprietário';

  @override
  String get enterShiguangAdminBackend =>
      'Entrar no painel de administração Shiguang';

  @override
  String get errorOccurred => 'Ocorreu um erro';

  @override
  String get creatorGuidelines => 'Diretrizes do Criador';

  @override
  String get playGuide => 'Guia do Jogo';

  @override
  String get lianlianShiguang => 'Lian Lian Shi Guang';

  @override
  String get copyrightNotice => '© 2026 Mo Yu Bai';

  @override
  String get cumulativeBenefits => 'Benefícios Acumulados';

  @override
  String get perkFirstEncounter => 'Primeiro Olhar';

  @override
  String get perkFirstEncounterReward =>
      '20 Flores + Título exclusivo de novato';

  @override
  String get perkGlimmerThrob => 'Brilho Palpitante';

  @override
  String get perkGlimmerThrobReward =>
      'Moldura de perfil exclusiva [Brilho Palpitante]';

  @override
  String get perkStarryWhisper => 'Sussurro Estelar';

  @override
  String get perkStarryWhisperReward => 'Balão de chat exclusivo + 50 Flores';

  @override
  String get perkRomanticSunset => 'Pôr do Sol Romântico';

  @override
  String get perkRomanticSunsetReward => 'Ícone de aplicativo exclusivo';

  @override
  String get perkHeartbeat => 'Batida do Coração';

  @override
  String get perkHeartbeatReward => 'Efeito ao tocar na tela + 100 Flores';

  @override
  String get perkEternalVow => 'Juramento Eterno';

  @override
  String get perkEternalVowReward =>
      'Moldura de perfil animada avançada + 200 Flores';

  @override
  String get perkSoulIntersection => 'Encontro de Almas';

  @override
  String get perkSoulIntersectionReward =>
      'Efeito de balão de chat animado + Título avançado exclusivo';

  @override
  String get perkExclusiveWait => 'Devoção Exclusiva';

  @override
  String get perkExclusiveWaitReward =>
      'Placa de nome animada VIP + 500 Flores';

  @override
  String get perkBrilliantGalaxy => 'Galáxia Brilhante';

  @override
  String get perkBrilliantGalaxyReward =>
      'Efeito de entrada exclusivo + Suporte dedicado';

  @override
  String get perkTopBeloved => 'Amor Supremo';

  @override
  String get perkTopBelovedReward => 'Caixa de presente física VIP exclusiva';

  @override
  String get cumulativeRomanticBond => 'Vínculo romântico acumulado';

  @override
  String get allTopPrivilegesUnlocked =>
      'Você desbloqueou todos os privilégios máximos!';

  @override
  String rechargeAmountForNextTier(String amount) {
    return 'Recarregue mais NT\$ $amount para desbloquear o próximo nível';
  }

  @override
  String get storyContentCannotBeEmpty =>
      'O conteúdo da história não pode ficar em branco';

  @override
  String get writeYourStoryHint => 'Escreva a história de vocês...';

  @override
  String get characterBannerTitle => 'Banner da página do personagem';

  @override
  String get mailDeleteTitle => 'Excluir mensagens';

  @override
  String mailDeleteConfirm(int count) {
    return 'Tem certeza de que deseja excluir $count mensagens?\nAs mensagens excluídas não podem ser recuperadas.';
  }

  @override
  String mailDeleteSuccess(int count) {
    return '$count mensagens excluídas';
  }

  @override
  String get mailDeleteFailed =>
      'Falha ao excluir. Tente novamente mais tarde.';

  @override
  String get mailCancelSelection => 'Cancelar seleção';

  @override
  String mailSelectedCount(int count) {
    return '$count selecionadas';
  }

  @override
  String get moreOptions => 'Mais';

  @override
  String mailDeleteSelected(int count) {
    return 'Excluir $count mensagens';
  }

  @override
  String get officialManagementTeam => 'Equipe de Administração do LoveyDovey';

  @override
  String get rewardCampaignTitle => 'Presente do evento';

  @override
  String get rewardCampaignMissingData =>
      'Este e-mail de presente não contém os dados do evento. Tente novamente mais tarde.';

  @override
  String rewardCampaignClaimSuccess(int amount) {
    return 'Você recebeu $amount Flores';
  }

  @override
  String get rewardCampaignAlreadyClaimed => 'Este presente já foi recebido';

  @override
  String get rewardCampaignClaimFailed =>
      'Falha ao receber. Tente novamente mais tarde.';

  @override
  String get rewardCampaignContains => 'Este e-mail contém';

  @override
  String rewardCampaignFlowerAmount(int amount) {
    return '$amount Flores';
  }

  @override
  String rewardCampaignDeadline(String date) {
    return 'Prazo para receber: $date';
  }

  @override
  String get rewardCampaignClaiming => 'Recebendo…';

  @override
  String get rewardCampaignClaimed => 'Recebido';

  @override
  String get rewardCampaignEnded => 'O evento terminou';

  @override
  String get rewardCampaignClaimButton => 'Receber presente';

  @override
  String get mailDetailTitle => 'Mensagem';

  @override
  String mailSender(String name) {
    return 'Remetente: $name';
  }

  @override
  String get mailCaseNumber => 'Número do caso';

  @override
  String get mailCopyCaseNumber => 'Copiar número do caso';

  @override
  String get mailCaseNumberCopied => 'Número do caso copiado';

  @override
  String get profilePageAboutMe => 'Sobre mim';

  @override
  String get profilePageTabBio => 'Biografia';

  @override
  String get profilePageTabCharacters => 'Personagens';

  @override
  String get profilePageTabMoments => 'Publicações';

  @override
  String get profilePageEditProfile => 'Editar perfil';

  @override
  String get profilePageFriends => 'Amigos';

  @override
  String get profilePageWorks => 'Obras';

  @override
  String get profilePageFollowing => 'Seguindo';

  @override
  String get profilePageFollowers => 'Seguidores';

  @override
  String get profilePageHeartbeatDiary => 'Diário do coração';

  @override
  String get profilePageEditCharacter => 'Editar personagem';

  @override
  String get profilePagePreviewCharacter => 'Visualizar perfil do personagem';

  @override
  String get profilePageNoBio => 'Ainda não há uma biografia';

  @override
  String get profilePageNoBioHint => 'Toque para escrever algo sobre você.';

  @override
  String get profilePageCreateCharacter => 'Criar novo personagem';

  @override
  String get profilePageNoCharacters => 'Nenhum personagem foi criado ainda';

  @override
  String get profilePageNoCharactersHint =>
      'Comece a criar seu primeiro personagem.';

  @override
  String get profilePageCharacterActions => 'Ações do personagem';

  @override
  String get profilePagePublic => 'Público';

  @override
  String get profilePagePrivate => 'Privado';

  @override
  String get profilePageCreator => 'Criador';

  @override
  String get profilePageSelectPostingIdentity =>
      'Selecionar identidade da publicação';

  @override
  String get profilePagePostAsCreator => 'Publicar como criador';

  @override
  String get profilePagePublicCharacter => 'Personagem público';

  @override
  String get profilePagePrivateCharacter => 'Personagem privado';

  @override
  String get profilePagePleaseSignIn => 'Faça login primeiro';

  @override
  String get profilePagePublishMoment => 'Publicar';

  @override
  String get profilePageFilterAll => 'Tudo';

  @override
  String get profilePageFilterCreator => 'Eu';

  @override
  String get profilePageFilterCharacter => 'Personagens';

  @override
  String get profilePageMomentsLoadFailed => 'Falha ao carregar as publicações';

  @override
  String get profilePageTryAgainLater => 'Tente novamente mais tarde.';

  @override
  String get profilePageNoCreatorMoments => 'Você ainda não publicou nada';

  @override
  String get profilePageNoCreatorMomentsHint =>
      'O conteúdo publicado como criador aparecerá aqui.';

  @override
  String get profilePageNoCharacterMoments =>
      'Seus personagens ainda não publicaram nada';

  @override
  String get profilePageNoCharacterMomentsHint =>
      'O conteúdo publicado como personagem aparecerá aqui.';

  @override
  String get profilePageNoMoments => 'Ainda não há publicações';

  @override
  String get profilePageNoMomentsHint =>
      'As publicações feitas por você e seus personagens aparecerão aqui.';

  @override
  String get profilePageDeleteMomentTitle => 'Excluir publicação';

  @override
  String get profilePageDeleteMomentConfirm =>
      'Tem certeza de que deseja excluir permanentemente esta publicação?';

  @override
  String get profilePageCancel => 'Cancelar';

  @override
  String get profilePageDelete => 'Excluir';

  @override
  String get profilePageMomentDeleted => 'Publicação excluída';

  @override
  String get profilePageDeleteFailed =>
      'Falha ao excluir. Tente novamente mais tarde.';

  @override
  String get profilePageReferralCompleted => 'Convite Estelar Concluído';

  @override
  String profilePageInviter(String inviterId) {
    return 'Quem convidou: $inviterId';
  }

  @override
  String get profilePageReferralRewardReceived =>
      'Ambas as partes receberam 50 Flores';

  @override
  String get profilePageClaimed => 'Recebido';

  @override
  String profilePageInviterBound(String inviterId) {
    return 'Quem convidou foi vinculado: $inviterId';
  }

  @override
  String get profilePageReferralProgressHint =>
      'Após concluir 15 mensagens de conversa, ambas as partes receberão 50 Flores cada';

  @override
  String get profilePageAlreadyCheckedIn => 'Você já fez check-in hoje';

  @override
  String get profilePageReferralBindFailed =>
      'Falha ao vincular. Tente novamente mais tarde.';

  @override
  String get profilePageCharacterNotFound =>
      'Não foi possível encontrar os dados deste personagem';

  @override
  String get periodGuideTitle => 'Como usar o Diário Menstrual?';

  @override
  String get periodGuideContent =>
      '① Primeiro, selecione uma data no calendário.\n② Selecione “Começou hoje”, “Ainda estou menstruada” ou “Terminou hoje”.\n③ Selecione seu humor e sua condição física do dia. Você também pode adicionar suas próprias observações.\n④ Toque em Salvar para que o personagem possa entender como você está se sentindo hoje durante a conversa.\n\nAs datas previstas serão ajustadas com base no seu histórico e servem apenas como referência para seu acompanhamento pessoal.';

  @override
  String get periodGotIt => 'Entendi';

  @override
  String get periodSelectAtLeastOne =>
      'Selecione pelo menos um item para registrar';

  @override
  String get periodFutureDateError =>
      'Não é possível marcar o estado da menstruação em uma data futura.';

  @override
  String get periodAlreadyOngoingError =>
      'Já existe uma menstruação em andamento. Finalize-a primeiro.';

  @override
  String get periodNoOngoingError =>
      'Não há nenhuma menstruação em andamento. Primeiro, selecione “Começou hoje”.';

  @override
  String get periodBeforeStartError =>
      'A data não pode ser anterior à data de início da menstruação atual.';

  @override
  String get periodEndBeforeStartError =>
      'A data de término não pode ser anterior à data de início.';

  @override
  String periodRecordSaved(String date) {
    return 'O registro de $date foi salvo';
  }

  @override
  String get periodSaveFailed => 'Falha ao salvar. Tente novamente mais tarde';

  @override
  String get periodDeleteTitle => 'Excluir este registro menstrual?';

  @override
  String get periodDeleteContent =>
      'Após a exclusão, a média do ciclo e a próxima previsão serão recalculadas.';

  @override
  String get periodCancel => 'Cancelar';

  @override
  String get periodDelete => 'Excluir';

  @override
  String get periodNoOngoing => 'Não há nenhuma menstruação em andamento';

  @override
  String periodDayCount(int count) {
    return '$countº dia da menstruação';
  }

  @override
  String get periodHelp => 'Como Usar';

  @override
  String get periodAverageCycle => 'Ciclo Médio';

  @override
  String get periodAverageDuration => 'Duração Média da Menstruação';

  @override
  String periodDays(int count) {
    return '$count dias';
  }

  @override
  String get periodNextPrediction => 'Próxima Previsão';

  @override
  String get periodCalculatedAfterRecording => 'Calculada após o registro';

  @override
  String get periodInsufficientData =>
      'Os dados atuais são insuficientes. Por enquanto, a previsão usará um ciclo de 28 dias e uma menstruação de 5 dias.';

  @override
  String get periodPredictionDisclaimer =>
      'A previsão é baseada nos registros existentes. As datas servem apenas como referência para seu acompanhamento pessoal.';

  @override
  String get periodStartedToday => 'Começou Hoje';

  @override
  String get periodStillOngoing => 'Ainda Estou Menstruada';

  @override
  String get periodEndedToday => 'Terminou Hoje';

  @override
  String get periodDateNotReached => 'Esse dia ainda não chegou～';

  @override
  String get periodDateBeforeStart =>
      'Esta data é anterior à data de início da menstruação atual.';

  @override
  String get periodMoodOkay => 'Bem';

  @override
  String get periodMoodHappy => 'Feliz';

  @override
  String get periodMoodLow => 'Desanimada';

  @override
  String get periodMoodUnwell => 'Indisposta';

  @override
  String get periodMoodIrritable => 'Irritada';

  @override
  String get periodMoodTired => 'Cansada';

  @override
  String get periodMoodAnxious => 'Ansiosa';

  @override
  String get periodSymptomAbdominalPain => 'Dor Abdominal';

  @override
  String get periodSymptomLowerBackPain => 'Dor Lombar';

  @override
  String get periodSymptomHeadache => 'Dor de Cabeça';

  @override
  String get periodSymptomBreastTenderness => 'Sensibilidade nos Seios';

  @override
  String get periodSymptomSwelling => 'Inchaço';

  @override
  String get periodSymptomSleepy => 'Sonolência';

  @override
  String get periodSymptomIncreasedAppetite => 'Aumento do Apetite';

  @override
  String get periodSymptomDigestiveDiscomfort => 'Desconforto Digestivo';

  @override
  String periodDiaryTitle(String characterName) {
    return 'Diário Carinhoso de $characterName';
  }

  @override
  String get periodLoadFailed =>
      'Falha ao carregar os registros. Tente novamente mais tarde';

  @override
  String get periodWeekdaySun => 'Dom';

  @override
  String get periodWeekdayMon => 'Seg';

  @override
  String get periodWeekdayTue => 'Ter';

  @override
  String get periodWeekdayWed => 'Qua';

  @override
  String get periodWeekdayThu => 'Qui';

  @override
  String get periodWeekdayFri => 'Sex';

  @override
  String get periodWeekdaySat => 'Sáb';

  @override
  String get periodSaveInstruction =>
      'Depois de selecionar o estado, toque em “Salvar Registro de Hoje” na parte inferior para salvá-lo.';

  @override
  String get periodTodayMood => 'Humor de Hoje (Selecione quantos quiser)';

  @override
  String get periodMoodDescription =>
      'Estas são anotações do diário desse dia, não ícones exibidos no calendário.';

  @override
  String get periodOtherMood => 'Outro Humor';

  @override
  String get periodOtherMoodHint => 'Por exemplo: magoada, insegura……';

  @override
  String get periodTodaySymptoms =>
      'Condição Física de Hoje (Selecione quantas quiser)';

  @override
  String get periodOtherSymptom => 'Outra Condição Física';

  @override
  String get periodOtherSymptomHint =>
      'Por exemplo: sentir frio, falta de apetite……';

  @override
  String periodNoteForCharacter(String characterName) {
    return 'O que você deseja contar a $characterName (Opcional)';
  }

  @override
  String get periodNoteHint =>
      'Por exemplo: hoje quero descansar em paz e não quero que me pressionem……';

  @override
  String get periodSaving => 'Salvando…';

  @override
  String get periodSaveToday => 'Salvar Registro de Hoje';

  @override
  String get periodHistory => 'Histórico Menstrual';

  @override
  String get periodOngoing => 'Em Andamento';

  @override
  String periodTotalDays(int count) {
    return '$count dias no total';
  }

  @override
  String get periodDeleteRecord => 'Excluir Registro';

  @override
  String get privateProfilePleaseSignIn => 'Faça login primeiro';

  @override
  String privateProfileLoreLoadFailed(String error) {
    return 'Falha ao carregar os Fragmentos de Memória: $error';
  }

  @override
  String privateProfileWriteNewLore(int count, int limit) {
    return 'Escrever um novo Fragmento de Memória ($count / $limit)';
  }

  @override
  String get privateProfileNoLore => 'Ainda não há Fragmentos de Memória';

  @override
  String get privateProfileNoLoreHint =>
      'Você pode organizar aqui configurações de teste, pistas da história e memórias importantes do personagem.';

  @override
  String get privateProfileUntitledLore => 'Fragmento sem título';

  @override
  String get privateProfileEdit => 'Editar';

  @override
  String get privateProfileDelete => 'Excluir';

  @override
  String get privateProfileAddLore => 'Adicionar Fragmento de Memória';

  @override
  String get privateProfileLoreTitle => 'Título';

  @override
  String get privateProfileLoreTeaser => 'Dica breve';

  @override
  String get privateProfileLoreContent => 'Conteúdo completo';

  @override
  String get privateProfileLockLore => 'Bloquear fragmento';

  @override
  String get privateProfileLockLoreHint =>
      'Atualmente, os personagens privados só podem ser vistos pelos criadores. Este campo será mantido para ser utilizado caso o personagem se torne público.';

  @override
  String get privateProfileCancel => 'Cancelar';

  @override
  String get privateProfileTitleContentRequired =>
      'Preencha o título e o conteúdo';

  @override
  String get privateProfileLoreAdded => 'Fragmento de Memória adicionado';

  @override
  String get privateProfileAddFailed =>
      'Falha ao adicionar. Tente novamente mais tarde';

  @override
  String get privateProfilePublish => 'Publicar';

  @override
  String get privateProfileDeleteLoreTitle => 'Excluir Fragmento de Memória';

  @override
  String get privateProfileDeleteLoreConfirm =>
      'Tem certeza de que deseja excluir permanentemente este Fragmento de Memória?';

  @override
  String get privateProfileLoreDeleted => 'Fragmento de Memória excluído';

  @override
  String get privateProfileDeleteFailed =>
      'Falha ao excluir. Tente novamente mais tarde';

  @override
  String get privateProfileEditLore => 'Editar Fragmento de Memória';

  @override
  String get privateProfileSave => 'Salvar';

  @override
  String get editProfileBirthdayReminderTitle => 'Um pequeno lembrete';

  @override
  String get editProfileBirthdayReminderContent =>
      'Sua data de nascimento afetará as felicitações dos personagens, os presentes de aniversário e os eventos relacionados.\n\nRecomendamos que você confirme sua data de nascimento antes de concluir a configuração\npara evitar que as futuras recompensas de aniversário sejam afetadas.';

  @override
  String get editProfileGotIt => 'Entendi';

  @override
  String get editProfileBirthdayConfirmTitle => 'Confirmar data de nascimento';

  @override
  String get editProfileBirthdayConfirmContent =>
      'Verifique se sua data de nascimento está correta.\n\nEla será utilizada para felicitações, presentes de aniversário e eventos relacionados.\n\nPara impedir que as recompensas de aniversário sejam recebidas mais de uma vez, a data de nascimento não poderá ser alterada após a conclusão da configuração.\n\nTem certeza de que deseja usar esta data de nascimento?';

  @override
  String get editProfileReturnToEdit => 'Voltar para editar';

  @override
  String get editProfileConfirmSetting => 'Confirmar configuração';

  @override
  String get editProfileDefaultNickname => 'Viajante recém-conhecido';

  @override
  String get editProfileNoChanges => 'Não há alterações para salvar';

  @override
  String editProfileCreateFailed(String error) {
    return 'Falha ao criar os dados: $error';
  }

  @override
  String editProfileAvatarNumber(int number) {
    return 'Avatar $number';
  }

  @override
  String get editProfileImageSelectionFailed =>
      'Falha ao selecionar a imagem. Selecione outra imagem';

  @override
  String get editProfileCancel => 'Cancelar';

  @override
  String get editProfileConfirm => 'Confirmar';

  @override
  String get editProfileImageProcessingFailed =>
      'Falha ao processar a imagem. Selecione outra imagem';

  @override
  String editProfileLoadFailed(String error) {
    return 'Falha ao carregar os dados: $error';
  }

  @override
  String get editProfileBioLabel => 'Biografia';

  @override
  String get editProfileBioHelper =>
      'Apresente-se brevemente ou descreva seu estilo criativo';

  @override
  String get editProfileBioHint =>
      'Por exemplo: gosto de criar personagens românticos de fantasia, obsessivos e imersivos.';

  @override
  String get editProfileUserNotFound => 'Usuário não encontrado';

  @override
  String get editProfileGenerateIdFailed =>
      'Falha ao gerar o ID do Jogador. Tente novamente';

  @override
  String get editProfileSignedInUserNotFound =>
      'Não foi possível encontrar o usuário conectado no momento';

  @override
  String editProfileAvatarReadFailed(int statusCode) {
    return 'Falha ao carregar o avatar. Código de status: $statusCode';
  }

  @override
  String editProfileAvatarFileNotFound(String path) {
    return 'Não foi possível encontrar o arquivo de avatar selecionado: $path';
  }

  @override
  String get editProfileAvatarEmpty =>
      'Os dados da imagem do avatar estão vazios';

  @override
  String get chatPageSendFailed =>
      'Falha ao enviar. Tente novamente mais tarde';

  @override
  String get chatPageRegenerateFailed =>
      'Falha ao gerar novamente. A mensagem original foi mantida. Tente novamente.';

  @override
  String get chatPageRegenerating => 'Pensando novamente...';

  @override
  String get chatPageThinkingTooLong =>
      'Ele parece estar pensando profundamente. Tente novamente mais tarde……';

  @override
  String get chatPageAlreadyReplying =>
      'Ele está respondendo. Aguarde um momento e não envie novamente';

  @override
  String get chatPageMediaUploadFailed =>
      'Falha ao enviar a mídia. Tente novamente';

  @override
  String get chatPageReportReceived =>
      'Agradecemos pelo seu relato. Vamos verificá-lo o mais rápido possível';

  @override
  String chatPageMessagesDeleted(int count) {
    return '$count mensagens excluídas com sucesso';
  }

  @override
  String chatPageSelectPhotoFailed(String error) {
    return 'Não foi possível selecionar a foto: $error';
  }

  @override
  String get chatPageRecordingNotFound => 'Arquivo de gravação não encontrado';

  @override
  String get chatPageRecordingEmpty => 'O arquivo de gravação está vazio';

  @override
  String chatPageAudioPlaybackFailed(String error) {
    return 'Falha ao reproduzir o áudio: $error';
  }

  @override
  String get chatPageMicrophonePermissionRequired =>
      'É necessário permitir o acesso ao microfone para gravar';

  @override
  String chatPageStartRecordingFailed(String error) {
    return 'Não foi possível iniciar a gravação: $error';
  }

  @override
  String get chatPageRecordingCreationFailed =>
      'Falha ao criar o arquivo de gravação. Grave novamente';

  @override
  String chatPageRecordingFailed(String error) {
    return 'Falha na gravação: $error';
  }

  @override
  String get chatPageRecordingNotFoundRetry =>
      'Arquivo de gravação não encontrado. Grave novamente';

  @override
  String get chatPageRecordingEmptyRetry =>
      'O arquivo de gravação está vazio. Grave novamente';

  @override
  String get chatPageNoRecordingToSend => 'Não há nenhuma gravação para enviar';

  @override
  String chatPagePointCost(int count) {
    return '$count pontos';
  }

  @override
  String get chatPageVoiceUploading => 'Enviando gravação de voz……';

  @override
  String get chatPageChangeWatermarkColor => 'Alterar a cor da marca-d’água';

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
      'Selecione um personagem secundário.';

  @override
  String get characterEditSelectGender => 'Selecione o gênero do personagem.';

  @override
  String get characterEditCharacterSettings => 'Configurações do Personagem';

  @override
  String get characterEditWorldview => 'Ambientação do Mundo';

  @override
  String get characterEditSettingsMinLength =>
      'As configurações do personagem devem conter pelo menos 10 caracteres.';

  @override
  String get characterEditWorldviewMinLength =>
      'A ambientação do mundo deve conter pelo menos 20 caracteres.';

  @override
  String get characterEditSupportingCharacters => 'Personagens Secundários';

  @override
  String get characterEditCharacterImage => 'Imagem do Personagem';

  @override
  String get characterEditWorldviewHint =>
      'Descreva o contexto, a história, a época, as regiões, as facções, os sistemas, a tecnologia, a magia e as regras do mundo.';

  @override
  String get characterEditSettingsHint =>
      'Descreva a personalidade, os valores, a forma de pensar, as reações emocionais, os hábitos, a forma de falar e as crenças fundamentais do personagem.';

  @override
  String get characterEditUnknownCharacter => 'Personagem Desconhecido';

  @override
  String get characterEditEditSupportingCharacter =>
      'Editar Personagem Secundário';

  @override
  String get characterEditAddSupportingCharacter =>
      'Adicionar Personagem Secundário';

  @override
  String get characterEditSupportingCharacterName =>
      'Nome do Personagem Secundário';

  @override
  String get characterEditGender => 'Gênero';

  @override
  String get characterEditMale => 'Masculino';

  @override
  String get characterEditFemale => 'Feminino';

  @override
  String get characterEditOther => 'Outro';

  @override
  String get characterEditAge => 'Idade';

  @override
  String get characterEditIdentityOccupation => 'Identidade／Profissão';

  @override
  String get characterEditRelationshipWithMain =>
      'Relação com o Personagem Principal';

  @override
  String get characterEditRelationshipHint =>
      'Descreva o passado, a posição, os sentimentos, os segredos e a relação atual com o personagem principal.';

  @override
  String get characterEditCharacterProfile => 'Perfil do Personagem';

  @override
  String get characterEditCharacterProfileHint =>
      'Descreva a personalidade, a aparência, os hábitos, os valores, as habilidades, as preferências, as aversões e as experiências importantes do personagem.';

  @override
  String get characterEditSpeakingStyle => 'Modo de Falar';

  @override
  String get characterEditSpeakingStyleHint =>
      'Por exemplo: fala rapidamente, faz comentários sarcásticos e se expressa de forma direta.';

  @override
  String get characterEditSupportingNameRequired =>
      'Insira o nome do personagem secundário.';

  @override
  String get characterEditSupportingGenderRequired =>
      'Selecione o gênero do personagem secundário.';

  @override
  String get characterEditProfileRequired => 'Preencha o perfil do personagem.';

  @override
  String get characterEditRelationshipTooLong =>
      'A relação com o personagem principal excedeu 1.500 caracteres.';

  @override
  String get characterEditProfileTooLong =>
      'O perfil do personagem excedeu 1.500 caracteres.';

  @override
  String get characterEditSave => 'Salvar';

  @override
  String get characterEditAdd => 'Adicionar';

  @override
  String get creatorProfileNoBio => 'Ainda não há uma biografia';

  @override
  String get creatorProfileNoBioHint =>
      'Este criador ainda não adicionou uma apresentação.';

  @override
  String get creatorProfileNoCreatorMoments =>
      'O criador ainda não publicou nada';

  @override
  String get creatorProfileNoCreatorMomentsHint =>
      'O conteúdo público publicado como criador aparecerá aqui.';

  @override
  String get creatorProfileNoCharacterMoments =>
      'Os personagens do criador ainda não publicaram nada';

  @override
  String get creatorProfileNoCharacterMomentsHint =>
      'O conteúdo publicado pelos personagens públicos do criador aparecerá aqui.';

  @override
  String get creatorProfileNoPublicMoments =>
      'Ainda não há publicações públicas';

  @override
  String get creatorProfileNoPublicMomentsHint =>
      'As publicações públicas do criador e de seus personagens aparecerão aqui.';

  @override
  String get creatorProfilePublicWorks => 'Obras Públicas';

  @override
  String get creatorProfileLikesReceived => 'Curtidas Recebidas';

  @override
  String get creatorProfileFollow => 'Seguir';

  @override
  String get creatorProfileFollowing => 'Seguindo';

  @override
  String get creatorProfileUnfollowed => 'Deixou de seguir';

  @override
  String creatorProfileFollowedCreator(String creatorName) {
    return 'Seguindo $creatorName';
  }

  @override
  String get creatorProfileOperationFailed =>
      'Falha na operação. Tente novamente mais tarde';

  @override
  String creatorProfileWorksLoadFailed(String error) {
    return 'Falha ao carregar as obras: $error';
  }

  @override
  String get characterProfileShareInvitation =>
      'Um convite para um encontro de LoveyDovey';

  @override
  String characterProfileShareCreator(String creatorName) {
    return 'Criador: $creatorName';
  }

  @override
  String characterProfileShareMessage(String characterName) {
    return 'Pesquise “$characterName” no LoveyDovey e comece uma história que pertence somente a vocês dois.';
  }

  @override
  String get characterProfileInvitationLabel =>
      'Cartão de Convite do Personagem';

  @override
  String characterProfileCardCreator(String creatorName) {
    return 'Criador  $creatorName';
  }

  @override
  String get characterProfileCardSearchHint =>
      'Pesquise o personagem e comece o encontro';

  @override
  String get characterProfileScanToDownload => 'Escaneie para Baixar';

  @override
  String characterProfileShareTitle(String characterName) {
    return 'Compartilhar o personagem “$characterName”';
  }

  @override
  String characterProfileShareSubject(String characterName) {
    return 'Conheça $characterName no LoveyDovey';
  }

  @override
  String get characterProfileShareFailed =>
      'Falha ao criar o cartão de convite. Tente novamente mais tarde';

  @override
  String get characterProfilePrivateShareUnavailable =>
      'Personagens privados não podem ser compartilhados no momento';

  @override
  String get characterProfileShareCard => 'Compartilhar Cartão de Convite';

  @override
  String get characterProfileShareCharacter => 'Compartilhar Personagem';

  @override
  String get characterProfileReportCharacter => 'Denunciar Personagem';

  @override
  String get characterProfileTranslate => 'Traduzir';

  @override
  String get loginMethodInfoTooltip => 'Informações sobre os métodos de login';

  @override
  String get characterEditCoreSetting =>
      'Configurações principais do personagem';

  @override
  String get characterEditCoreSettingHint =>
      'Descreva a personalidade do personagem, seus padrões de comportamento, sua forma de interagir com os outros e seu jeito de falar.\n\nPor exemplo: Ele parece frio e reservado, mas na verdade é muito atencioso. Mantém distância de desconhecidos, cuida da pessoa de quem gosta por meio de suas ações, fala de forma breve e direta e não utiliza apelidos excessivamente doces ou provocantes.';

  @override
  String get characterEditNameDescription =>
      'Este é o nome do personagem exibido publicamente. O sistema gerará automaticamente um nome de usuário para o personagem após a conclusão da criação.';

  @override
  String get characterEditNameHint => 'Digite o nome do personagem';

  @override
  String get characterEditAgeDescription =>
      'Defina a idade do personagem. Você também pode informar a idade aparente de acordo com a ambientação.';

  @override
  String get characterEditAgeHint => 'Por exemplo: 25';

  @override
  String get characterEditOccupationDescription =>
      'A identidade ou profissão atual do personagem, como estudante, médico, cavaleiro ou empresário.';

  @override
  String get characterEditBirthdayDescription =>
      'Defina o aniversário do personagem usando quatro dígitos ou uma barra para separar o mês e o dia.';

  @override
  String get characterEditBirthdayHint => 'Por exemplo: 0825 ou 08/25';

  @override
  String get characterEditHeightDescription =>
      'Defina a altura do personagem em centímetros.';

  @override
  String get characterEditHeightHint => 'Por exemplo: 182';

  @override
  String get characterEditGenderDescription =>
      'O sistema utilizará os pronomes adequados de acordo com o gênero do personagem.';

  @override
  String get characterEditAppearanceDescription =>
      'Descreva os traços faciais, o penteado, as roupas e outras características físicas do personagem.';

  @override
  String get characterEditPlayerIdentityDescription =>
      'Defina a identidade do jogador na história, como assistente, colega de classe ou amigo de infância.';

  @override
  String get characterEditWorldviewDescription =>
      'Descreva a época, o local, o contexto social e as regras especiais da história. Este conteúdo será exibido publicamente na seção “Apresentação do personagem” da página do personagem, portanto evite incluir segredos ou detalhes da trama que você não queira que os jogadores saibam antecipadamente.';

  @override
  String get characterEditStorySummaryDescription =>
      'Apresente brevemente esta história em uma frase para facilitar a compreensão da situação do personagem.';

  @override
  String get characterEditStorySummaryHint =>
      'Por exemplo: Uma história de amor que começa com uma relação contratual com um médico frio e distante';

  @override
  String get characterEditInitialStoryDescription =>
      'A situação da história que o jogador verá ao entrar na sala de conversa pela primeira vez.';

  @override
  String get characterEditFirstLineDescription =>
      'A primeira frase que o personagem diz ao encontrar o jogador pela primeira vez.';

  @override
  String get characterEditCustomStatusBar =>
      'Barra de status da história (opcional)';

  @override
  String get characterEditCustomStatusBarDescription =>
      'Aplica-se apenas ao Modo História e ao Modo Imersivo. Você pode configurar o estado, a localização, a roupa ou as informações de relacionamento do personagem para que sejam sempre exibidos no final das respostas. Se deixado em branco, nenhuma barra de status será gerada.';

  @override
  String get characterProfileCharacterIntro => 'Apresentação do personagem';

  @override
  String get characterProfileNoIntroduction =>
      'O criador ainda não adicionou uma apresentação do personagem';

  @override
  String get characterProfileViewMore => 'Ver mais';

  @override
  String get characterProfileCollapse => 'Ver menos';

  @override
  String get characterEditSelectedTagOrder =>
      'Arraste as etiquetas selecionadas para ajustar a ordem de exibição';

  @override
  String get mailActivityGiftFallback => 'Presente do evento';

  @override
  String get mailFilterAll => 'Tudo';

  @override
  String get mailFilterCollected => 'Salvas';

  @override
  String get mailCollectedEmptyTitle => 'Ainda não há cartas salvas';

  @override
  String get mailCollectedEmptyHint =>
      'Abra a carta que deseja salvar e toque no botão de salvar no canto superior direito.';

  @override
  String get mailQixiLimitedBadge => 'Edição limitada de Qixi';

  @override
  String get mailQixiThreeDayPromise =>
      'Qixi de LoveyDovey・Uma promessa de três dias';

  @override
  String mailQixiFromCharacter(String characterName) {
    return 'Carta de Qixi de $characterName';
  }

  @override
  String mailFromCharacter(String characterName) {
    return 'De $characterName';
  }

  @override
  String get mailQixiCollectionLabel => 'Coleção limitada de Qixi 2026';

  @override
  String get mailShareGenerating => 'Criando a imagem para compartilhar……';

  @override
  String mailShareQixiMessage(String characterName) {
    return 'Recebi uma carta limitada de Qixi escrita por $characterName';
  }

  @override
  String get mailShareDefaultMessage => 'Uma carta de 「LoveyDovey」';

  @override
  String get mailShareImageFailed =>
      'Falha ao criar a imagem para compartilhar. Tente novamente mais tarde';

  @override
  String get mailCollectedSuccess => 'Carta salva';

  @override
  String get mailCollectedCancelled => 'Carta removida dos itens salvos';

  @override
  String get mailCollectedUpdateFailed =>
      'Falha ao atualizar o estado de salvamento. Tente novamente mais tarde';

  @override
  String get mailRemoveCollectionTooltip => 'Remover dos itens salvos';

  @override
  String get mailAddCollectionTooltip => 'Salvar carta';

  @override
  String get mailShareTooltip => 'Compartilhar carta';

  @override
  String mailQixiDayNumber(int day) {
    return 'Dia $day';
  }

  @override
  String get mailQixiDetailTitle => 'Carta limitada de Qixi';

  @override
  String get mailQixiShareTooltip => 'Compartilhar carta de Qixi';

  @override
  String get qixiMaxThreeFriends =>
      'Neste evento, você pode selecionar no máximo 3 personagens amigos';

  @override
  String get qixiLoginRequired =>
      'Faça login antes de participar do evento de Qixi';

  @override
  String get qixiOutsideEventPeriod =>
      'O evento de Qixi não está disponível no momento';

  @override
  String get qixiSelectAtLeastOne =>
      'Selecione pelo menos um personagem amigo primeiro';

  @override
  String get qixiMysteryCharacter => 'Personagem Misterioso';

  @override
  String qixiOpeningStory(String characterName) {
    return '(Com a aproximação do Qixi, a Via Láctea que dormia nas profundezas da noite desperta silenciosamente. As luzes das estrelas espalhadas começam a se reunir lentamente no horizonte, como se esperassem por duas pessoas dispostas a cumprir o encontro e escrever seus nomes lado a lado.)\n\n(Diz a lenda que a Ponte das Pegas só se ilumina para aqueles que realmente desejam se encontrar. Quando o seu nome e o de \"$characterName\" aparecem juntos sobre o rio de estrelas, uma luz suave atravessa a noite e cai nesta sala de conversa que pertence apenas a vocês dois.)\n\n(A partir deste momento, vocês passam a compartilhar uma \"Promessa de Qixi de Três Dias\". Os dias não precisam ser consecutivos, nem é preciso preparar uma grande declaração de amor. Durante o evento, basta voltar aqui em três dias diferentes e compartilhar uma saudação, um sentimento ou alguma pequena coisa que aconteceu hoje.)\n\n(A cada encontro bem-sucedido, uma nova estrela se acenderá na Ponte das Pegas. Quando as três luzes estiverem acesas, os sentimentos e as memórias espalhados pelas conversas de vocês se transformarão, após o fim do terceiro dia concluído, em uma carta limitada de Qixi escrita especialmente para você.)\n\n(Agora, o primeiro raio de luz estelar já desceu. Do outro lado da Ponte das Pegas, parece que \"$characterName\" também recebeu essa promessa.)\n\n——A Promessa de Qixi de Três Dias começa agora.';
  }

  @override
  String get qixiRoomOpenedLastMessage =>
      'A Promessa de Qixi de Três Dias começou';

  @override
  String get qixiCompanionSlotsFull =>
      'Todas as vagas de acompanhantes de Qixi já foram selecionadas';

  @override
  String get qixiSingleRoomOpened =>
      'Sua sala de conversa exclusiva de Qixi está aberta';

  @override
  String qixiMultipleRoomsOpened(int count) {
    return '$count salas de conversa exclusivas de Qixi estão abertas';
  }

  @override
  String get qixiCreateRoomFailed =>
      'Não foi possível criar a sala de conversa de Qixi. Tente novamente mais tarde';

  @override
  String get qixiEventStartsAt => 'O evento começa em 8/19 às 00:00';

  @override
  String get qixiEventActiveUntil =>
      'Evento em andamento · Termina em 8/26 às 23:59';

  @override
  String get qixiEventEnded => 'Este evento de Qixi terminou';

  @override
  String get qixiEventHeroTitle =>
      'Qixi de Lovey Time · Com Você até a Ponte das Pegas';

  @override
  String get qixiCharacterSelected => 'Selecionado';

  @override
  String get qixiFriendListLoadFailed =>
      'Não foi possível carregar a lista de amigos. Tente novamente mais tarde';

  @override
  String get qixiNoFriendCharacters =>
      'Você ainda não possui personagens amigos';

  @override
  String get qixiNoFriendCharactersHint =>
      'Encontre primeiro um personagem de quem você goste e depois volte para atravessar a Ponte das Pegas juntos!';

  @override
  String get qixiLoadingCharacter => 'Carregando dados do personagem……';

  @override
  String get qixiEventPageTitle => 'Evento Limitado de Qixi';

  @override
  String get qixiEventRules =>
      'Durante o evento, escolha 3 datas diferentes, envie uma mensagem na sala de conversa exclusiva de Qixi e receba com sucesso uma resposta do personagem para acender uma das três luzes estelares. A carta limitada será enviada após o fim do terceiro dia concluído. As datas do evento e o progresso diário seguem o Horário de Taiwan (UTC+8).';

  @override
  String qixiSelectCompanions(int count) {
    return 'Selecionar Acompanhantes ($count/3)';
  }

  @override
  String get qixiSelectionLockedHint =>
      'Você pode selecionar até 3 personagens adicionados como amigos. Depois de escolhidos, eles não poderão ser trocados.';

  @override
  String get qixiConfirmCompanions => 'Confirmar Acompanhantes';

  @override
  String get encounterDailyQuote1 =>
      'Hoje, talvez uma nova história esteja esperando por você.';

  @override
  String get encounterDailyQuote2 => 'Hoje, deixe o coração falar primeiro.';

  @override
  String get encounterDailyQuote3 =>
      'Hoje, talvez alguém esteja esperando para conhecer você.';

  @override
  String get encounterDailyQuote4 =>
      'Hoje, experimente entrar em uma nova história.';

  @override
  String get encounterDailyQuote5 =>
      'Que tipo de frio na barriga você vai encontrar hoje?';

  @override
  String get encounterDailyQuote6 =>
      'Hoje, guarde um pouquinho de expectativa para você.';

  @override
  String get encounterDailyQuote7 =>
      'Hoje, um novo encontro já está começando.';

  @override
  String get encounterDailyQuote8 =>
      'Hoje, talvez o destino traga uma pequena surpresa.';

  @override
  String get encounterDailyQuote9 => 'Hoje, deixe um encontro começar devagar.';

  @override
  String get encounterDailyQuote10 =>
      'Hoje, talvez alguém faça você parar por um instante.';

  @override
  String get encounterDailyQuote11 => 'Quem você gostaria de conhecer hoje?';

  @override
  String get encounterDailyQuote12 =>
      'Hoje, não deixe escapar uma conexão que está se aproximando silenciosamente.';

  @override
  String get encounterJoinedToday => 'Entraram hoje no Lovey Time';

  @override
  String get encounterPopularChats =>
      'Muito populares nas conversas recentemente';

  @override
  String get qixiBannerActiveUntil => 'Por tempo limitado · Até 8/26 às 23:59';

  @override
  String get qixiBannerStartsAt =>
      'Disponível por tempo limitado a partir de 8/19';

  @override
  String get encounterRecentlyArrived => 'Chegaram recentemente ao Lovey Time';

  @override
  String get encounterRecentlyArrivedPlain =>
      'Chegaram recentemente ao Lovey Time';

  @override
  String get encounterViewMore => 'Ver mais';

  @override
  String get encounterLovePrompt => 'Que tipo de romance você quer viver hoje?';

  @override
  String get encounterNoCharacters => 'Ainda não há personagens';

  @override
  String get encounterAllLoveTags => 'Todas as Tags de Romance';

  @override
  String get chatQixiLetterSent => 'A carta limitada foi enviada';

  @override
  String get chatQixiLetterPendingTonight =>
      'As três luzes estelares estão acesas · A carta será enviada depois desta noite';

  @override
  String get chatQixiTodayCompleted => 'A estrela de hoje está acesa';

  @override
  String get chatQixiTodayNotCompleted =>
      'O progresso de hoje ainda não foi concluído';

  @override
  String get chatQixiPromiseTitle =>
      'Qixi de Lovey Time · Promessa de Três Dias';

  @override
  String chatQixiStarProgress(int count) {
    return 'Luz Estelar $count/3';
  }

  @override
  String get chatQixiProgressRule =>
      'Complete uma conversa em três dias diferentes para acender as estrelas. A carta limitada será enviada após o fim do terceiro dia. O progresso diário é calculado de acordo com o Horário de Taiwan (UTC+8).';

  @override
  String chatQixiDayNumber(int day) {
    return 'Dia $day';
  }

  @override
  String get chatWebPurchaseUnavailable =>
      'As compras não estão disponíveis atualmente na versão web. Use o aplicativo Lovey Time para comprar Flowers ou assinar.';

  @override
  String get chatAiThinkingTimeout =>
      'Ele parece estar perdido em pensamentos. Tente novamente daqui a pouco……';

  @override
  String get chatAiResponseBlocked =>
      'Os pensamentos dele parecem um pouco perturbados. Tente dizer isso novamente de uma forma mais gentil.';

  @override
  String get chatRecordingStartFailed =>
      'Não foi possível iniciar a gravação. Tente novamente mais tarde.';

  @override
  String get chatRecordingPlaybackFailed =>
      'Não foi possível reproduzir a gravação. Tente novamente mais tarde.';

  @override
  String get chatRoomNotReady =>
      'A sala de conversa ainda não está pronta. Tente novamente mais tarde.';

  @override
  String get chatRegenerateLimitReached =>
      'Você já usou todas as regenerações de hoje';

  @override
  String get chatTypingIndicator => 'A outra pessoa está digitando……';

  @override
  String get chatRegenerateCountSyncFailed =>
      'A regeneração foi concluída, mas o contador não pôde ser sincronizado. Atualize mais tarde.';

  @override
  String get chatRoomNotFound =>
      'Não foi possível encontrar a sala de conversa deste personagem';

  @override
  String get momentsSearchTooltip => 'Pesquisar no Mural de Momentos';

  @override
  String get momentsCreatorNotFound =>
      'Não foi possível encontrar as informações deste criador';

  @override
  String get momentCommentLoadFailed =>
      'Não foi possível carregar os comentários. Tente novamente mais tarde';

  @override
  String get momentCollapseReplies => 'Recolher respostas';

  @override
  String momentViewOtherReplies(int count) {
    return 'Ver mais $count respostas';
  }

  @override
  String get momentSwitchCommentIdentity => 'Trocar identidade do comentário';

  @override
  String get momentSendCommentTooltip => 'Enviar comentário';

  @override
  String get momentShareCharactersLoadFailed =>
      'Não foi possível carregar os personagens do chat. Tente novamente mais tarde';

  @override
  String get momentReportLoginRequired =>
      'Faça login antes de denunciar esta publicação';

  @override
  String get momentReportSubmitted =>
      'A denúncia foi enviada. Faremos a análise';

  @override
  String get momentSelectShareCharacter =>
      'Escolha um personagem com quem você já conversou para compartilhar esta publicação';

  @override
  String get momentTagCharacterUnavailable =>
      'Esta marcação não está vinculada ao perfil de um personagem';

  @override
  String get momentCharacterNotFound =>
      'Não foi possível encontrar os dados do personagem';

  @override
  String get appUpdateTitle => 'Nova versão disponível';

  @override
  String get appUpdateMessage =>
      'Uma nova versão do LoveyDovey está disponível. Atualize agora para obter os recursos e correções mais recentes.';

  @override
  String get appUpdateLater => 'Mais tarde';

  @override
  String get appUpdateGo => 'Atualizar agora';

  @override
  String get appUpdateCurrentVersion => 'Versão atual';

  @override
  String get appUpdateLatestVersion => 'Versão mais recente';

  @override
  String get appUpdateStoreOpenFailed =>
      'Não foi possível abrir a loja agora. Tente novamente mais tarde.';

  @override
  String get auth_error_requires_recent_login =>
      'Sua sessão expirou. Entre novamente antes de alterar a senha.';

  @override
  String get auth_error_too_many_requests =>
      'Muitas tentativas. Tente novamente mais tarde.';

  @override
  String get auth_error_network_failed =>
      'A conexão de rede está instável no momento. Tente novamente mais tarde.';

  @override
  String get change_password_failed =>
      'Não foi possível alterar a senha. Tente novamente mais tarde.';

  @override
  String get change_password_account_not_found =>
      'Não foi possível encontrar a conta conectada no momento. Entre novamente e tente outra vez.';

  @override
  String get change_password_not_password_account =>
      'Esta conta não utiliza login com e-mail e senha, portanto a senha não pode ser alterada aqui.';

  @override
  String get change_password_same_as_current =>
      'A nova senha não pode ser igual à senha atual.';

  @override
  String get change_password_success_title => 'Senha atualizada';

  @override
  String get change_password_success_message =>
      'Sua nova senha foi definida. Use-a na próxima vez que entrar.';

  @override
  String get change_password_title => 'Alterar senha';

  @override
  String get change_password_security_title => 'Segurança da conta';

  @override
  String get change_password_description =>
      'Digite primeiro sua senha atual para confirmar sua identidade e, em seguida, defina uma nova senha de login.';

  @override
  String get change_password_current_label => 'Senha atual';

  @override
  String get change_password_current_required => 'Digite sua senha atual';

  @override
  String get change_password_new_label => 'Nova senha';

  @override
  String get change_password_new_required => 'Digite uma nova senha';

  @override
  String get change_password_new_min_length =>
      'A nova senha deve ter pelo menos 6 caracteres';

  @override
  String get change_password_confirm_label => 'Confirmar nova senha';

  @override
  String get change_password_confirm_required =>
      'Digite novamente a nova senha';

  @override
  String get change_password_mismatch => 'As novas senhas não coincidem';

  @override
  String get change_password_hint =>
      'A senha deve ter pelo menos 6 caracteres. Após alterá-la, use a nova senha ao entrar novamente em outros dispositivos.';

  @override
  String get character_npc_add => '＋ Adicionar personagem secundário';

  @override
  String character_npc_added_count(int count) {
    return 'Personagens secundários adicionados: $count';
  }

  @override
  String get character_npc_unnamed => 'Personagem secundário sem nome';

  @override
  String get character_npc_title => 'Configurações dos personagens secundários';

  @override
  String get character_npc_description =>
      'Crie personagens importantes que aparecerão na história para tornar o universo do personagem mais completo.';

  @override
  String get character_npc_empty_title =>
      'Nenhum personagem secundário adicionado';

  @override
  String get character_npc_empty_description =>
      'Após adicioná-los, você poderá consultar, editar e gerenciar suas configurações aqui.';

  @override
  String character_npc_age(String age) {
    return '$age anos';
  }

  @override
  String character_npc_relationship_with_main(String relationship) {
    return 'Relação com o personagem principal: $relationship';
  }

  @override
  String get character_management_login_required =>
      'Entre na sua conta primeiro';

  @override
  String get character_management_character_tab => 'Personagens';

  @override
  String get character_management_creator_tab => 'Criadores';

  @override
  String get character_management_blocked_characters_empty =>
      'Os personagens com quem você interromper o contato aparecerão aqui.';

  @override
  String get character_management_blocked_creators_load_failed =>
      'Não foi possível carregar os criadores bloqueados';

  @override
  String get character_management_blocked_creators_empty =>
      'Os criadores que você bloquear aparecerão aqui.';

  @override
  String get character_management_creator_fallback => 'Criador';

  @override
  String get character_management_blocked_creator_status => 'Criador bloqueado';

  @override
  String get character_management_blocked_creator_description =>
      'Os personagens públicos desse criador e os que ele adicionar futuramente não aparecerão nas recomendações.';

  @override
  String get character_management_unblock_creator_title =>
      'Desbloquear criador';

  @override
  String character_management_unblock_creator_confirm(String creatorName) {
    return 'Tem certeza de que deseja desbloquear “$creatorName”?\n\nApós o desbloqueio, esse criador e seus personagens poderão voltar a aparecer nas recomendações. Os personagens que você bloqueou individualmente continuarão bloqueados.';
  }

  @override
  String character_management_unblock_creator_success(String creatorName) {
    return '“$creatorName” foi desbloqueado';
  }

  @override
  String get character_management_unblock_creator_failed =>
      'Não foi possível desbloquear. Tente novamente mais tarde';

  @override
  String get character_management_title => 'Gerenciamento de personagens';

  @override
  String get character_management_subtitle =>
      'Gerencie os personagens com quem você interrompeu o contato';

  @override
  String get character_management_character_fallback => 'Personagem';

  @override
  String get character_management_blocked_character_status =>
      'Contato interrompido';

  @override
  String get character_management_blocked_character_description =>
      'Interrompe as conversas e notificações sem excluir os dados relacionados.';

  @override
  String character_management_unblock_character_confirm(String charName) {
    return 'Tem certeza de que deseja desbloquear “$charName”? Após o desbloqueio, o conteúdo relacionado poderá voltar a aparecer.';
  }

  @override
  String get creator_follow_following_title => 'Criadores que sigo';

  @override
  String get creator_follow_followers_title => 'Jogadores que me seguem';

  @override
  String creator_follow_load_failed(String error) {
    return 'Falha ao carregar: $error';
  }

  @override
  String get creator_follow_empty_following_title =>
      'Você ainda não segue nenhum criador';

  @override
  String get creator_follow_empty_followers_title =>
      'Você ainda não tem seguidores';

  @override
  String get creator_follow_empty_following_description =>
      'Siga os criadores de que você gosta pelo perfil de um personagem ou pela Oficina de Criadores.';

  @override
  String get creator_follow_empty_followers_description =>
      'Os jogadores que seguirem você aparecerão aqui.';

  @override
  String get creator_follow_unknown_player => 'Jogador desconhecido';

  @override
  String creator_follow_player_id(String playerId) {
    return 'ID: $playerId';
  }

  @override
  String get creator_follow_no_player_id => 'ID de jogador ainda não definido';

  @override
  String get creator_follow_following => 'Seguindo';

  @override
  String get creator_follow_unfollow_title => 'Deixar de seguir';

  @override
  String get creator_follow_unfollow_confirm =>
      'Tem certeza de que deseja deixar de seguir este criador?';

  @override
  String get creator_follow_unfollow => 'Deixar de seguir';

  @override
  String interaction_history_load_failed(String error) {
    return 'Falha ao carregar: $error';
  }

  @override
  String get creator_profile_report_creator => 'Denunciar criador';

  @override
  String get creator_profile_block_creator => 'Bloquear criador';

  @override
  String get creator_profile_report_login_required =>
      'Entre na sua conta antes de denunciar um criador';

  @override
  String get creator_profile_report_self_not_allowed =>
      'Você não pode denunciar seu próprio perfil de criador';

  @override
  String creator_profile_report_reason_prompt1(String creatorName) {
    return 'Selecione o motivo para denunciar “$creatorName”:';
  }

  @override
  String get creator_profile_report_reason_inappropriate =>
      'Conteúdo impróprio ou que viola as regras';

  @override
  String get creator_profile_report_reason_harassment =>
      'Assédio, ataques ou conteúdo de ódio';

  @override
  String get creator_profile_report_reason_impersonation =>
      'Falsidade ideológica ou uso de identidade falsa';

  @override
  String get creator_profile_report_reason_spam =>
      'Spam ou divulgação mal-intencionada';

  @override
  String get creator_profile_report_success =>
      'Recebemos sua denúncia. Agradecemos por nos informar';

  @override
  String get creator_profile_report_failed =>
      'Não foi possível enviar a denúncia. Tente novamente mais tarde';

  @override
  String get creator_profile_block_login_required =>
      'Entre na sua conta antes de bloquear um criador';

  @override
  String get creator_profile_block_self_not_allowed =>
      'Você não pode bloquear a si mesmo';

  @override
  String creator_profile_block_confirm(String creatorName) {
    return 'Tem certeza de que deseja bloquear “$creatorName”?\n\nApós o bloqueio, você não verá mais o perfil público desse criador. Os personagens públicos que ele criou também serão adicionados à sua lista de bloqueio.';
  }

  @override
  String get creator_profile_block_confirm_button => 'Confirmar bloqueio';

  @override
  String creator_profile_block_success(String creatorName) {
    return '“$creatorName” foi bloqueado';
  }

  @override
  String get creator_profile_block_failed =>
      'Não foi possível bloquear. Tente novamente mais tarde';

  @override
  String get creator_scene_edit_title_edit => 'Editar cena';

  @override
  String get creator_scene_edit_title_add => 'Adicionar cena';

  @override
  String get creator_scene_edit_heading_edit =>
      'Ajuste o início desta história';

  @override
  String get creator_scene_edit_heading_add =>
      'Escreva o início de uma nova história';

  @override
  String get creator_scene_edit_scene_title_label => 'Título da cena';

  @override
  String get creator_scene_edit_scene_title_hint =>
      'Exemplo: Reencontro em uma noite chuvosa';

  @override
  String get creator_scene_edit_description_label => 'Descrição da cena';

  @override
  String get creator_scene_edit_description_hint =>
      'Descreva quando e onde a história acontece, as relações envolvidas e a situação.';

  @override
  String get creator_scene_edit_opening_label => 'Abertura do personagem';

  @override
  String get creator_scene_edit_opening_hint =>
      'Escreva a primeira reação ou fala do personagem ao entrar nesta história.';

  @override
  String get creator_scene_edit_opening_note =>
      'A abertura do personagem será o primeiro ato desta cena. As conversas seguintes continuarão centradas na personalidade original do personagem.';

  @override
  String get creator_scene_edit_save_changes => 'Salvar alterações';

  @override
  String get creator_scene_edit_save_scene => 'Salvar cena';

  @override
  String get creator_scene_edit_error_title_required =>
      'Preencha primeiro o título da cena.';

  @override
  String get creator_scene_edit_error_description_required =>
      'Preencha primeiro a descrição da cena.';

  @override
  String get creator_scene_edit_error_opening_required =>
      'Preencha primeiro a abertura do personagem.';

  @override
  String get creator_scene_edit_save_failed =>
      'Não foi possível salvar. Tente novamente mais tarde.';

  @override
  String get creator_scene_delete_title => 'Excluir cena?';

  @override
  String get creator_scene_delete_target_fallback => 'esta cena';

  @override
  String creator_scene_delete_confirm(String sceneTitle) {
    return 'Tem certeza de que deseja excluir “$sceneTitle”? Esta ação não poderá ser desfeita.';
  }

  @override
  String get creator_scene_delete_failed =>
      'Não foi possível excluir. Tente novamente mais tarde.';

  @override
  String get creator_scene_empty_title => 'Ainda não há cenas de criadores';

  @override
  String creator_scene_empty_description(String characterName) {
    return 'Crie histórias alternativas para $characterName\npara que os jogadores possam começar por uma história diferente.';
  }

  @override
  String get creator_scene_add => 'Adicionar cena';

  @override
  String get creator_scene_unnamed => 'Cena sem título';

  @override
  String creator_scene_opening(String opening) {
    return 'Abertura do personagem: $opening';
  }

  @override
  String get creator_scene_edit => 'Editar';

  @override
  String get creator_scene_delete => 'Excluir';

  @override
  String get creator_scene_title => 'Cenas de criadores';

  @override
  String get creator_scene_character_unavailable =>
      'Não foi possível carregar as informações do personagem no momento.';

  @override
  String get creator_scene_load_failed =>
      'Não foi possível carregar as cenas. Tente novamente mais tarde.';

  @override
  String get creator_scene_heading =>
      'Crie diferentes inícios de história para o personagem';

  @override
  String get custom_scene_edit_heading_edit =>
      'Ajuste esta história que pertence somente a você';

  @override
  String get custom_scene_edit_heading_add =>
      'Escreva uma história exclusiva para esta conversa';

  @override
  String get custom_scene_edit_description_hint =>
      'Descreva quando e onde a história acontece, as relações envolvidas e a situação pela qual deseja começar.';

  @override
  String get custom_scene_edit_note =>
      'As cenas que você cria não incluem uma abertura predefinida para o personagem. Ao começar, o personagem entrará na história de acordo com a descrição da cena e sua personalidade original.';

  @override
  String get moment_create_no_mentionable_characters =>
      'Não há personagens disponíveis para mencionar no momento.';

  @override
  String get moment_create_mention_my_characters =>
      'Mencionar meus personagens';

  @override
  String get moment_create_no_matching_characters =>
      'Nenhum personagem correspondente encontrado';

  @override
  String get moment_create_my_character => 'Meu personagem';

  @override
  String get moment_create_friend_character => 'Personagem de um amigo';

  @override
  String get moment_create_public_visibility_hint =>
      'A publicação aparecerá no Mural de Momentos';

  @override
  String get moment_create_private_visibility_hint =>
      'Visível somente dentro do círculo designado';

  @override
  String get moment_create_add_image => 'Adicionar imagem';

  @override
  String get moment_create_mention_character => 'Mencionar personagem';

  @override
  String get moment_edit_content_hint =>
      'Compartilhe o que você está sentindo...';

  @override
  String get moment_forward_chat_preview =>
      '【Uma publicação foi compartilhada】';

  @override
  String get feedback_image_too_large =>
      'O tamanho da imagem não pode exceder 10 MB';

  @override
  String get feedback_image_pick_failed =>
      'Não foi possível selecionar a imagem. Tente novamente mais tarde';

  @override
  String get feedback_category_general => 'Problema geral';

  @override
  String get feedback_category_bug => 'Relatar bug';

  @override
  String get feedback_category_suggestion => 'Sugestão de recurso';

  @override
  String get feedback_category_flower => 'Problema com pontos Flor';

  @override
  String get feedback_category_payment => 'Problema de recarga / pagamento';

  @override
  String get feedback_category_ai_reply => 'Problema com a resposta da IA';

  @override
  String get feedback_category_character_report => 'Denunciar personagem';

  @override
  String get feedback_category_moment_report => 'Denunciar publicação';

  @override
  String get feedback_screenshot_required_error =>
      'Anexe uma captura de tela para este tipo de problema para que possamos verificar a situação';

  @override
  String get feedback_login_required =>
      'Entre na sua conta antes de enviar o relato';

  @override
  String get feedback_mail_received_title =>
      '【Caso criado】Recebemos seu relato';

  @override
  String feedback_mail_received_body(String caseNumber) {
    return 'Recebemos seu relato e verificaremos a situação assim que possível.\n\nNúmero do caso: $caseNumber\n\nSe a equipe de suporte tiver alguma atualização, você receberá uma notificação pela caixa de entrada do LoveyDovey.';
  }

  @override
  String get feedback_submit_success =>
      'Seu relato foi enviado com sucesso. Agradecemos sua opinião!';

  @override
  String get feedback_submit_failed =>
      'Não foi possível enviar. Verifique sua conexão e tente novamente';

  @override
  String get feedback_category_section_title => 'Tipo de problema';

  @override
  String get feedback_reported_content_title => 'Conteúdo denunciado';

  @override
  String get feedback_screenshot_required_title =>
      'Captura do problema (obrigatória)';

  @override
  String get feedback_image_optional_title => 'Imagem adicional (opcional)';

  @override
  String get feedback_screenshot_required_description =>
      'Anexe uma captura de tela do momento em que o problema ocorreu para que nossa equipe possa verificar a situação.';

  @override
  String get feedback_image_optional_description =>
      'Se você tiver alguma imagem relacionada, também poderá anexá-la para ajudar nossa equipe na verificação.';

  @override
  String get feedback_footer_message =>
      'Sua opinião nos ajudará a continuar melhorando a experiência de jogo. Agradecemos!';

  @override
  String get feedback_select_image_semantics => 'Selecionar imagem do relato';

  @override
  String get feedback_opening_gallery => 'Abrindo a galeria…';

  @override
  String get feedback_select_image_upload =>
      'Toque aqui para selecionar uma imagem para enviar';

  @override
  String get feedback_image_requirements =>
      'Compatível com JPG e PNG, até 10 MB por imagem';

  @override
  String get feedback_submitting_semantics => 'Enviando';

  @override
  String get feedback_submit_semantics => 'Enviar relato';

  @override
  String get feedback_submit_button => 'Enviar';

  @override
  String get feedback_remove_image => 'Remover imagem';

  @override
  String get feedback_selected_image => 'Imagem selecionada';

  @override
  String get feedback_change_image => 'Alterar';

  @override
  String get profile_backpack_title => 'Minha mochila e vantagens exclusivas';

  @override
  String get profile_backpack_total_spent => 'Vínculo romântico acumulado';

  @override
  String profile_backpack_total_spent_amount(int amount) {
    return 'NT\$ $amount';
  }

  @override
  String get profile_backpack_physical_gift_status =>
      'Status de desbloqueio da caixa de presente física:';

  @override
  String get profile_backpack_vip_gift_title =>
      '【Amor supremo】Caixa de presente VIP física exclusiva';

  @override
  String get profile_backpack_vip_gift_contents =>
      'Inclui: carta manuscrita exclusiva + boneco representativo do personagem + carta oficial de agradecimento';

  @override
  String get profile_backpack_edit_shipping_info =>
      'Alterar informações de entrega';

  @override
  String get profile_backpack_unlock_shipping_info =>
      'Desbloqueada! Toque aqui para informar os dados de entrega';

  @override
  String get profile_backpack_shipping_registered =>
      'Seu endereço de entrega foi registrado com sucesso. Prepararemos seu presente assim que possível!';

  @override
  String profile_backpack_amount_remaining(int amount) {
    return 'Faltam apenas NT\$ $amount para desbloquear a grande recompensa física!';
  }

  @override
  String get profile_backpack_hint =>
      'Dica: Você pode conferir outras aparências e molduras de avatar na mochila.';

  @override
  String get profile_backpack_close => 'Fechar';

  @override
  String get profile_physical_gift_title =>
      '【Amor supremo】Caixa de presente física desbloqueada';

  @override
  String get profile_physical_gift_description =>
      'Agradecemos por sua extraordinária dedicação ao «LoveyDovey»!\nPreencha abaixo as informações de entrega. Enviaremos uma carta manuscrita exclusiva e um boneco representativo do personagem:';

  @override
  String get profile_physical_gift_recipient_name =>
      'Nome civil completo do destinatário';

  @override
  String get profile_physical_gift_phone => 'Telefone para contato';

  @override
  String get profile_physical_gift_address =>
      'Endereço completo de entrega (incluindo o CEP)';

  @override
  String get profile_physical_gift_character_name =>
      'Nome do personagem cujo boneco deseja receber';

  @override
  String get profile_physical_gift_character_hint =>
      'Exemplo: Digite o nome do personagem';

  @override
  String get profile_physical_gift_fill_later => 'Preencher depois';

  @override
  String get profile_physical_gift_required_error =>
      'Preencha todas as informações de entrega e informe o nome do personagem desejado!';

  @override
  String get profile_physical_gift_submit_success =>
      'Suas informações de entrega foram enviadas com sucesso! Aguarde nossa surpresa física!';

  @override
  String get profile_physical_gift_confirm_submit => 'Confirmar envio';

  @override
  String get profile_tooltip_announcement => 'Avisos';

  @override
  String get profile_tooltip_settings => 'Configurações';

  @override
  String get profile_tooltip_backpack => 'Minha mochila';

  @override
  String get profile_backpack_menu_title => 'Minha mochila';

  @override
  String get profile_about_me_title => 'Sobre mim';

  @override
  String get profile_tab_bio_title => 'Apresentação';

  @override
  String get profile_check_in_done => 'Check-in concluído';

  @override
  String get profile_check_in => 'Fazer check-in';

  @override
  String get profile_check_in_done_subtitle => 'Você já deixou sua marca hoje';

  @override
  String get profile_check_in_not_done_subtitle =>
      'Você ainda não fez check-in hoje';

  @override
  String get profile_likes_label => 'Curtidas';

  @override
  String get profile_heartbeat_diary_subtitle =>
      'Registre os momentos que fazem seu coração acelerar';

  @override
  String get profile_create_scene => 'Criar cena';

  @override
  String get profile_link_invalid => 'O formato do link é inválido';

  @override
  String get profile_link_open_failed => 'Não foi possível abrir este link';

  @override
  String get profile_link_default_name => 'Meu link';

  @override
  String get profile_publish_moment_short => 'Escrever este momento';

  @override
  String edit_profile_default_link_name(int index) {
    return 'Meu link $index';
  }

  @override
  String get edit_profile_done => 'Concluir';

  @override
  String get edit_profile_social_links => 'Redes sociais e links';

  @override
  String get edit_profile_add_link => 'Adicionar link';

  @override
  String get edit_profile_link_name_hint => 'Nome do link';

  @override
  String get edit_profile_link_url_hint => 'Insira o link';

  @override
  String get theme_name_starlight => 'Roxo estrelado';

  @override
  String get theme_name_sakura => 'Rosa sakura';

  @override
  String get theme_name_ocean => 'Azul oceano';

  @override
  String get theme_name_sunset => 'Laranja pôr do sol';

  @override
  String get theme_name_mint => 'Menta da floresta';

  @override
  String get theme_name_midnight => 'Modo noturno';

  @override
  String get theme_name_custom => 'Cor personalizada';

  @override
  String get theme_selection_choose_theme => 'Escolher cor do tema';

  @override
  String get theme_selection_title => 'Mudar o clima';

  @override
  String get theme_selection_description =>
      'Escolha sua cor de tema favorita e deixe o LoveyDovey ainda mais com a sua cara.';

  @override
  String get theme_selection_preview => 'Prévia';

  @override
  String get theme_selection_characters => 'Personagens';

  @override
  String get theme_selection_posts => 'Publicações';

  @override
  String theme_selection_previewing(String themeName) {
    return 'Prévia atual: $themeName';
  }

  @override
  String get theme_selection_apply => 'Aplicar tema';

  @override
  String get theme_selection_restore_default => 'Restaurar padrão';

  @override
  String get theme_selection_choose_color => 'Escolha sua cor exclusiva';

  @override
  String theme_selection_applied(String themeName) {
    return '“$themeName” foi aplicado';
  }

  @override
  String get welcome_guide_help => 'Guia do jogo';

  @override
  String get welcome_guide_start => 'Começar a jornada';

  @override
  String get welcome_guide_next => 'Próximo';

  @override
  String get welcome_guide_welcome_title => 'Boas-vindas ao «LoveyDovey»';

  @override
  String get welcome_guide_welcome_description =>
      'Aqui, cada encontro pode se transformar em uma história inesquecível. Esperamos que o «LoveyDovey» acompanhe você na criação de lindas memórias a dois.';

  @override
  String get welcome_guide_chat_title => 'Modos de conversa';

  @override
  String get welcome_guide_chat_description =>
      'O «LoveyDovey» oferece vários modos de conversa, cada um com uma experiência de interação diferente.';

  @override
  String get welcome_guide_daily_title => 'Modo cotidiano';

  @override
  String get welcome_guide_daily_description =>
      'Façam companhia um ao outro, compartilhem o dia a dia e aproveitem conversas leves e descontraídas.';

  @override
  String get welcome_guide_story_title => 'Modo história';

  @override
  String get welcome_guide_story_description =>
      'Avance na história do personagem e desbloqueie mais tramas e interações exclusivas.';

  @override
  String get welcome_guide_immersive_title => 'Modo imersivo';

  @override
  String get welcome_guide_immersive_description =>
      'Tenha conversas mais envolventes e realistas.';

  @override
  String get welcome_guide_chat_more =>
      'Para saber mais sobre os modos de conversa, consulte a seção «Ajuda do jogo».';

  @override
  String get welcome_guide_encounter_title => 'Encontros';

  @override
  String get welcome_guide_encounter_description =>
      'Cada personagem tem personalidade, história e voz únicas. Ao encontrar um personagem de que goste, adicione-o como amigo para conversar, interagir, compartilhar seu dia a dia e criar memórias juntos.';

  @override
  String get welcome_guide_more_title => 'Mais conteúdo';

  @override
  String get welcome_guide_more_description =>
      'Há também coleções, criadores, loja e muitos outros recursos. Acesse «Ajuda do jogo» para saber mais.';

  @override
  String preference_selection_max_error(int count) {
    return 'Você pode selecionar até $count preferências.';
  }

  @override
  String get preference_selection_save_failed =>
      'Não foi possível salvar suas preferências no momento. Tente novamente mais tarde.';

  @override
  String get preference_selection_title =>
      'Que tipo de pessoa você gostaria de conhecer?';

  @override
  String get preference_selection_description =>
      'Escolha de 3 a 5 tipos de que gosta para o LoveyDovey começar a conhecer você.';

  @override
  String get preference_selection_recommendation_note =>
      'As recomendações serão ajustadas gradualmente conforme suas interações para combinar melhor com você.';

  @override
  String get preference_selection_selected => 'Selecionado';

  @override
  String get preference_selection_start => 'Começar por Aqui';

  @override
  String get preference_group_personality => 'Personalidade e estilo';

  @override
  String get preference_group_relationship_age => 'Relação・Diferença de idade';

  @override
  String get preference_group_story => 'Atmosfera da história';

  @override
  String get preference_tag_gentle => 'Gentil';

  @override
  String get preference_tag_cold => 'Distante';

  @override
  String get preference_tag_scheming => 'Ardiloso';

  @override
  String get preference_tag_tsundere => 'Tsundere';

  @override
  String get preference_tag_loyal => 'Devotado';

  @override
  String get preference_tag_yandere => 'Yandere';

  @override
  String get preference_tag_mysterious => 'Misterioso';

  @override
  String get preference_tag_healing => 'Acolhedor';

  @override
  String get preference_tag_gap_moe => 'Contraste cativante';

  @override
  String get preference_tag_older => 'Mais velho';

  @override
  String get preference_tag_younger => 'Mais novo';

  @override
  String get preference_tag_ceo => 'CEO dominante';

  @override
  String get preference_tag_school => 'Escolar';

  @override
  String get preference_tag_workplace => 'Trabalho';

  @override
  String get preference_tag_ancient => 'Histórico';

  @override
  String get preference_tag_nonhuman => 'Não humano';

  @override
  String get encounter_load_failed =>
      'Não foi possível carregar os dados de encontros. Tente novamente mais tarde.';

  @override
  String get encounter_no_available_characters =>
      'Ainda não há personagens disponíveis para conhecer';

  @override
  String get encounter_category_empty =>
      'Não há personagens nesta categoria no momento';

  @override
  String get encounter_category_all => 'Tudo';

  @override
  String get encounter_category_new_characters => 'Novos personagens';

  @override
  String get encounter_category_xianxia => 'Xianxia';

  @override
  String get encounter_category_childhood_friend => 'Amigos de infância';

  @override
  String get encounter_category_master_disciple => 'Mestre e discípulo';

  @override
  String get encounter_category_sweet_romance => 'Romance doce';

  @override
  String get encounter_category_other => 'Outros';

  @override
  String get character_edit_tab_character_settings =>
      'Configurações do personagem';

  @override
  String get character_edit_test => 'Testar';

  @override
  String get character_edit_supporting_basic_info => 'Informações básicas';

  @override
  String get character_edit_supporting_main_setting =>
      'Relação com o personagem principal';

  @override
  String get character_edit_supporting_main_description =>
      'Descreva a relação deste personagem secundário com o personagem principal e seu papel na história.';

  @override
  String get character_edit_banner_preview_hint =>
      'Toque na imagem para visualizá-la em tamanho grande';

  @override
  String get character_edit_main_photo_hint =>
      'A primeira imagem será usada como avatar principal';

  @override
  String get character_edit_other_photos => 'Outras fotos do personagem';

  @override
  String get character_edit_photo_action_hint =>
      'Toque na foto para visualizá-la; toque no lápis para editar suas configurações';

  @override
  String character_edit_over_limit_warning(String label, String count) {
    return '$label ultrapassou o limite de $count caracteres. Corrija antes de publicar.';
  }

  @override
  String get memo_notification_channel_name => 'Lembretes';

  @override
  String get memo_notification_channel_description =>
      'Os personagens lembram os jogadores dos recados programados';

  @override
  String memo_notification_title(String characterName) {
    return '$characterName lembra você';
  }

  @override
  String memo_notification_tsundere(String memoContent) {
    return 'Não é como se eu estivesse preocupado com você. Só não quero que esqueça. Não se esqueça hoje: $memoContent';
  }

  @override
  String memo_notification_dominant(String memoContent) {
    return 'Já anotei seu compromisso. Cumpra-o no horário. Não se esqueça hoje: $memoContent';
  }

  @override
  String memo_notification_yandere(String memoContent) {
    return 'Você não pode esquecer, está bem? Eu sempre vou me lembrar. Não se esqueça hoje: $memoContent';
  }

  @override
  String memo_notification_gentle(String memoContent) {
    return 'Fiquei com receio de que você esquecesse por estar ocupado, então quis lembrar você. Não se esqueça hoje: $memoContent';
  }

  @override
  String memo_notification_cold(String memoContent) {
    return 'Tenho algo para lembrar você. Não se esqueça hoje: $memoContent';
  }

  @override
  String memo_notification_sunny(String memoContent) {
    return 'Ei, você ainda tem algo importante para fazer hoje! Não se esqueça: $memoContent';
  }

  @override
  String memo_notification_lazy(String memoContent) {
    return 'Embora eu queira continuar deitado, ainda preciso lembrar você. Não se esqueça hoje: $memoContent';
  }

  @override
  String memo_notification_older(String memoContent) {
    return 'Seja obediente e não esqueça o que precisa fazer hoje. Lembre-se: $memoContent';
  }

  @override
  String memo_notification_younger(String memoContent) {
    return 'Eu me lembrei direitinho por você! Não se esqueça hoje: $memoContent';
  }

  @override
  String memo_notification_mechanical(String memoContent) {
    return 'Lembrete ativado. Tarefa de hoje: $memoContent';
  }

  @override
  String memo_notification_default(String memoContent) {
    return 'Não se esqueça hoje: $memoContent';
  }

  @override
  String get recommendation_load_failed =>
      'Não foi possível carregar as recomendações no momento. Tente novamente mais tarde.';

  @override
  String get recommendation_reload => 'Recarregar';

  @override
  String get recommendation_empty =>
      'Ainda não há personagens para recomendar.';

  @override
  String get recommendation_title => 'Encontros escolhidos para você';

  @override
  String get recommendation_featured_title =>
      'Comece conhecendo estes personagens';

  @override
  String get recommendation_featured_subtitle =>
      'Primeiro, mostraremos os encontros que mais combinam com você.';

  @override
  String get recommendation_matched_behavior_title =>
      'Cada vez mais parecido com suas preferências';

  @override
  String get recommendation_matched_initial_title =>
      'Com base nas suas preferências iniciais';

  @override
  String get recommendation_matched_behavior_subtitle =>
      'A partir do quarto dia, suas interações recentes também influenciarão a ordem.';

  @override
  String get recommendation_matched_initial_subtitle =>
      'Por enquanto, usaremos as etiquetas escolhidas no início para reduzir as opções.';

  @override
  String get recommendation_explore_title => 'Talvez você também goste';

  @override
  String get recommendation_explore_subtitle =>
      'Manteremos algumas descobertas aleatórias para que você também possa conhecer alguém diferente de vez em quando.';

  @override
  String get recommendation_refreshing =>
      'Preparando novos encontros para você……';

  @override
  String get recommendation_badge_for_you => 'Recomendado para você';

  @override
  String get recommendation_badge_featured => 'Encontro em destaque';

  @override
  String get recommendation_badge_explore => 'Explorar';

  @override
  String get recommendation_default_occupation_hint =>
      'Dê uma olhada — talvez seja seu próximo encontro de tirar o fôlego.';

  @override
  String get recommendation_explore_fallback =>
      'Experimente algo diferente — talvez seja exatamente o que fará seu coração acelerar.';

  @override
  String get recommendation_behavior_hint_similar_type =>
      'Ultimamente, você tem visto mais personagens desse tipo';

  @override
  String get recommendation_behavior_hint_forming =>
      'Suas preferências de interação estão tomando forma aos poucos';

  @override
  String get recommendation_behavior_hint_recent =>
      'Selecionado com base nas suas interações recentes';

  @override
  String recommendation_reason_liked_tags(String tags) {
    return 'Porque você gosta de・$tags';
  }

  @override
  String get recommendation_reason_popular =>
      'Muitas pessoas têm visitado este personagem ultimamente';

  @override
  String get recommendation_reason_default =>
      'Talvez seja seu próximo encontro na hora certa';

  @override
  String get scene_delete_title => 'Excluir cena?';

  @override
  String scene_delete_content(String title) {
    return 'Tem certeza de que deseja excluir “$title”? Esta ação não poderá ser desfeita.';
  }

  @override
  String get scene_unnamed => 'Cena sem título';

  @override
  String get scene_cancel => 'Cancelar';

  @override
  String get scene_delete => 'Excluir';

  @override
  String get scene_delete_failed =>
      'Não foi possível excluir. Tente novamente mais tarde.';

  @override
  String get scene_start_failed =>
      'Não foi possível iniciar a cena no momento. Tente novamente mais tarde.';

  @override
  String get scene_end_title => 'Encerrar cena?';

  @override
  String get scene_end_content =>
      'Após encerrar a cena, você voltará à conversa normal. O histórico da conversa atual não será excluído.';

  @override
  String get scene_end_action => 'Encerrar cena';

  @override
  String get scene_ended => 'Cena encerrada';

  @override
  String get scene_end_failed =>
      'Não foi possível encerrar a cena no momento. Tente novamente mais tarde.';

  @override
  String get scene_active_label => 'Em andamento';

  @override
  String scene_opening(String opening) {
    return 'Abertura do personagem: $opening';
  }

  @override
  String get scene_edit => 'Editar';

  @override
  String get scene_start => 'Iniciar cena';

  @override
  String get scene_creator_load_failed =>
      'Não foi possível carregar as cenas do criador.';

  @override
  String get scene_creator_empty_title => 'Ainda não há cenas do criador';

  @override
  String get scene_creator_empty_body =>
      'O criador deste personagem ainda não criou histórias adicionais.';

  @override
  String get scene_custom_load_failed =>
      'Não foi possível carregar as cenas personalizadas.';

  @override
  String get scene_custom_empty_title =>
      'Você ainda não criou suas próprias cenas';

  @override
  String get scene_custom_empty_body =>
      'Crie uma história exclusiva para esta conversa.';

  @override
  String get scene_add => 'Adicionar cena';

  @override
  String get scene_title => 'Cenas';

  @override
  String get scene_tab_creator => 'Cenas do criador';

  @override
  String get scene_tab_custom => 'Criação própria';

  @override
  String get chat_book_player => 'Jogador';

  @override
  String get chat_book_title => 'Histórico de conversas';

  @override
  String get chat_book_export_pdf => 'Exportar PDF';

  @override
  String get chat_book_brand => '— LoveyDovey';

  @override
  String get chat_book_change_cover => 'Alterar capa';

  @override
  String get chat_book_cover_subtitle =>
      'Nossos momentos juntos · Livro de lembranças';

  @override
  String get chat_book_choose_cover => 'Escolher capa do livro de lembranças';

  @override
  String get chat_book_initial_story => 'História inicial';

  @override
  String chat_book_transcript_title(String characterName) {
    return '$characterName · Histórico de conversas';
  }

  @override
  String chat_book_continuation(String name) {
    return '$name · Continuação';
  }

  @override
  String get chat_book_previous_page => 'Página anterior';

  @override
  String get chat_book_next_page => 'Próxima página';

  @override
  String get chat_book_photo_message => '〔Foto〕';

  @override
  String get chat_book_audio_message => '〔Mensagem de voz〕';

  @override
  String get chat_book_generic_message => '〔Mensagem〕';

  @override
  String chat_book_export_failed(String error) {
    return 'Falha ao exportar o PDF: $error';
  }

  @override
  String email_policy_open_failed(String title) {
    return 'Não foi possível abrir $title. Verifique sua conexão e tente novamente.';
  }

  @override
  String email_policy_read_instruction(String title) {
    return 'Primeiro, abra e leia todo o conteúdo de $title. Depois, volte ao «LoveyDovey» para tocar em «Li e concordo».';
  }

  @override
  String get email_policy_opening => 'Abrindo……';

  @override
  String email_policy_read_full(String title) {
    return 'Ler $title na íntegra';
  }

  @override
  String email_policy_opened_ready(String title) {
    return '$title foi aberto. Agora você pode confirmar sua concordância.';
  }

  @override
  String email_policy_not_opened(String title) {
    return '$title ainda não foi aberto.';
  }

  @override
  String get email_policy_cancel_login => 'Cancelar login';

  @override
  String get email_policy_agree => 'Li e concordo';

  @override
  String get email_policy_status_check_failed =>
      'Não foi possível verificar o status de concordância no momento. Tente novamente mais tarde.';

  @override
  String get email_policy_login_notice =>
      'No primeiro login ou quando os termos forem atualizados, você deverá ler e aceitar os Termos de Serviço e a Política de Privacidade.';

  @override
  String get email_policy_refresh => 'Atualizar';

  @override
  String get email_policy_page_load_failed =>
      'Não foi possível carregar a página';

  @override
  String get email_policy_check_network =>
      'Verifique sua conexão e tente novamente.';

  @override
  String get email_policy_reload => 'Recarregar';

  @override
  String get login_method_info_google_title => 'Login rápido com Google';

  @override
  String get login_method_info_apple_title => 'Entrar com Apple';

  @override
  String get login_method_info_facebook_title => 'Entrar com Facebook';

  @override
  String get login_method_info_email_title => 'Conta LoveyDovey (e-mail)';

  @override
  String get login_method_info_email_provider => 'Conta LoveyDovey (e-mail)';

  @override
  String login_method_info_content(String providerName) {
    return 'Entre no «LoveyDovey» usando $providerName.\n\nAtenção:\n\n• $providerName e os demais métodos de login utilizam sistemas de contas diferentes.\n\n• Se você criar uma conta usando $providerName, continue entrando pelo mesmo método.\n\n• Os dados dos personagens, o histórico de conversas e o conteúdo adquirido não são compartilhados entre diferentes métodos de login.\n\nRecomendamos continuar usando o mesmo método após o primeiro login para evitar a criação de contas diferentes cujos dados não possam ser compartilhados.';
  }

  @override
  String get login_method_info_got_it => 'Entendi';

  @override
  String creator_studio_delete_failed(String error) {
    return 'Não foi possível excluir: $error';
  }

  @override
  String get creator_studio_subtitle =>
      'Guarde suas inspirações, organize seus personagens e conclua suas criações no seu próprio ritmo';

  @override
  String creator_studio_load_failed(String error) {
    return 'Não foi possível carregar o estúdio: $error';
  }

  @override
  String get creator_studio_add_character => 'Adicionar personagem';

  @override
  String get creator_studio_public_title => 'Personagens públicos';

  @override
  String get creator_studio_public_subtitle =>
      'Publicados e disponíveis para outros jogadores conhecerem';

  @override
  String get creator_studio_public_empty =>
      'Não há personagens públicos no momento';

  @override
  String get creator_studio_private_title => 'Personagens privados';

  @override
  String get creator_studio_private_subtitle => 'Visíveis somente para você';

  @override
  String get creator_studio_private_empty =>
      'Não há personagens privados no momento';

  @override
  String get creator_studio_draft_title => 'Rascunhos';

  @override
  String get creator_studio_draft_subtitle => 'Criações ainda não concluídas';

  @override
  String get creator_studio_draft_empty =>
      'Não há rascunhos inacabados no momento';

  @override
  String get creator_studio_draft_empty_title => 'Ainda não há rascunhos aqui';

  @override
  String get creator_studio_draft_empty_hint =>
      'Quando a inspiração surgir, anote-a primeiro aqui';

  @override
  String get creator_studio_status_public => 'Público';

  @override
  String get creator_studio_status_private => 'Privado';

  @override
  String get creator_studio_status_draft => 'Rascunho';

  @override
  String get creator_studio_character_load_failed =>
      'Não foi possível carregar os dados do personagem';

  @override
  String get creator_studio_delete_draft_tooltip => 'Excluir rascunho';

  @override
  String get creator_studio_unnamed_creator => 'Criador sem nome';

  @override
  String get creator_studio_no_bio => 'Apresentação ainda não preenchida';

  @override
  String get chat_input_tools => 'Recursos';

  @override
  String get chat_input_expand_tools => 'Mostrar recursos';

  @override
  String get chat_input_stop => 'Parar';

  @override
  String get chat_input_send => 'Enviar';

  @override
  String get chat_side_menu_section_chat => 'Conversa';

  @override
  String get chat_side_menu_section_relationship => 'Relacionamento';

  @override
  String get chat_side_menu_section_memory => 'Gerenciamento de memórias';

  @override
  String get character_navigator_confidential_title => 'Arquivo confidencial';

  @override
  String get character_navigator_unavailable_message =>
      'Este personagem pode ter sido definido como privado, retirado da plataforma, arquivado por violação das regras ou excluído.';

  @override
  String get character_navigator_got_it => 'Entendi';

  @override
  String get character_navigator_load_failed_title => 'Falha ao carregar';

  @override
  String get character_navigator_load_failed_message =>
      'Os dados do personagem estão temporariamente indisponíveis. Tente novamente mais tarde.';

  @override
  String get character_navigator_confirm => 'OK';

  @override
  String get character_profile_add_bookmark => 'Salvar personagem';

  @override
  String get character_profile_remove_bookmark => 'Remover dos salvos';

  @override
  String get character_profile_pronoun_female => 'Ela';

  @override
  String get character_profile_pronoun_male => 'Ele';

  @override
  String get character_profile_pronoun_neutral => 'Elu';

  @override
  String get chat_home_pin_limit_reached =>
      'Você pode fixar até 3 conversas. Desafixe outra conversa primeiro.';

  @override
  String get chat_home_pinned_success => 'Conversa fixada';

  @override
  String get chat_home_unpinned_success => 'Conversa desafixada';

  @override
  String chat_home_pin_update_failed(String error) {
    return 'Não foi possível atualizar o status de fixação: $error';
  }

  @override
  String get chat_home_unpin => 'Desafixar';

  @override
  String get chat_home_pin => 'Fixar conversa';

  @override
  String chat_home_time_label(String time) {
    return 'Horário: $time';
  }

  @override
  String get main_check_in_already_done => 'Você já fez check-in hoje';

  @override
  String get nav_recommend => 'Recomendações';

  @override
  String get moments_auto_reply_title =>
      'Permitir que a IA responda automaticamente às publicações dos jogadores';

  @override
  String get moments_auto_reply_description =>
      'Quando ativado, o sistema poderá escolher este personagem para responder às publicações dos jogadores.';

  @override
  String get mailOriginalQuestionLabel => 'Sua pergunta original';

  @override
  String get hidden_moments_empty_hint => 'Ainda não há publicações ocultas';

  @override
  String get moment_search_unavailable =>
      'A pesquisa está temporariamente indisponível. Tente novamente mais tarde.';

  @override
  String get moment_search_hint =>
      'Pesquisar publicações públicas, personagens ou criadores';

  @override
  String get moment_search_instruction =>
      'Digite o conteúdo da publicação, o nome do personagem ou o nome do criador';

  @override
  String get moment_search_no_results =>
      'Nenhuma publicação pública relacionada foi encontrada';

  @override
  String get settingsErrorTitle => 'Ocorreu um erro';

  @override
  String get settingsChangePasswordSubtitle =>
      'Confirme sua senha atual e defina uma nova senha de login';

  @override
  String get settingsCreatorGuidelines => 'Diretrizes para criadores';

  @override
  String get settingsPlayGuide => 'Guia do jogo';

  @override
  String get language_selection_subtitle =>
      'Escolha o idioma de sua preferência';

  @override
  String get search_character_hint =>
      'Pesquisar personagens, criadores, profissões ou etiquetas';

  @override
  String get search_character_clear => 'Limpar';

  @override
  String get search_character_recent => 'Pesquisas recentes';

  @override
  String get search_character_load_failed =>
      'Não foi possível carregar os dados da pesquisa. Tente novamente mais tarde.';

  @override
  String get search_character_popular => 'Os favoritos do momento';

  @override
  String search_character_result_count(int count) {
    return '$count personagens encontrados';
  }

  @override
  String get shop_tab_monthly => 'Passe mensal';

  @override
  String shop_joined_days(int days) {
    return 'Você está no LoveyDovey há $days dias';
  }

  @override
  String get shop_vip_tier_1_title => 'Amor à primeira vista';

  @override
  String get shop_vip_tier_1_reward =>
      '20 pontos Flor + título exclusivo de iniciante';

  @override
  String get shop_vip_tier_2_title => 'Cintilar do coração';

  @override
  String get shop_vip_tier_2_reward =>
      'Moldura de avatar exclusiva 【Cintilar do coração】';

  @override
  String get shop_vip_tier_3_title => 'Sussurros sob as estrelas';

  @override
  String get shop_vip_tier_3_reward =>
      'Balão de conversa exclusivo + 50 pontos Flor';

  @override
  String get shop_vip_tier_4_title => 'Pôr do sol romântico';

  @override
  String get shop_vip_tier_4_reward => 'Ícone exclusivo do aplicativo';

  @override
  String get shop_vip_tier_5_title => 'Coração palpitante';

  @override
  String get shop_vip_tier_5_reward =>
      'Efeito ao tocar na tela (Lottie) + 100 pontos Flor';

  @override
  String get shop_vip_tier_6_title => 'Promessa eterna';

  @override
  String get shop_vip_tier_6_reward =>
      'Moldura de avatar animada avançada + 200 pontos Flor';

  @override
  String get shop_vip_tier_7_title => 'Encontro de almas';

  @override
  String get shop_vip_tier_7_reward =>
      'Efeito animado de balão de conversa + título avançado exclusivo';

  @override
  String get shop_vip_tier_8_title => 'Devoção só para você';

  @override
  String get shop_vip_tier_8_reward =>
      'Placa de nome animada premium + 500 pontos Flor';

  @override
  String get shop_vip_tier_9_title => 'Galáxia deslumbrante';

  @override
  String get shop_vip_tier_9_reward =>
      'Efeito de entrada Lottie exclusivo + atendimento dedicado';

  @override
  String get shop_vip_tier_10_title => 'Amor supremo';

  @override
  String get shop_vip_tier_10_reward =>
      '【Caixa de presente VIP física exclusiva】 (Carta manuscrita + Boneco do personagem)';

  @override
  String get shop_vip_total_bond => 'Vínculo romântico acumulado';

  @override
  String get shop_vip_all_unlocked =>
      'Você desbloqueou todos os privilégios premium!';

  @override
  String shop_vip_next_unlock(int amount) {
    return 'Recarregue mais NT\$ $amount para desbloquear o próximo nível';
  }

  @override
  String get call_connecting => 'Conectando a chamada...';

  @override
  String get call_listening_auto_send =>
      'Ouvindo... (Será enviado automaticamente quando você terminar de falar)';

  @override
  String get call_listening_release_to_send => 'Ouvindo... (Solte para enviar)';

  @override
  String call_sending_transcript(String text) {
    return ' $text\n\n(Enviando...)';
  }

  @override
  String get help_translation_fallback =>
      'O guia do jogo ainda não está disponível neste idioma. Por enquanto, ele será exibido em chinês tradicional.';

  @override
  String get help_all_categories => 'Tudo';

  @override
  String get help_subtitle_companion =>
      'Recursos para o dia a dia e ferramentas úteis';

  @override
  String get help_subtitle_ai_chat => 'Conversa, voz e interações inteligentes';

  @override
  String get help_subtitle_creation =>
      'Configurações de personagens e recursos de criação';

  @override
  String get help_subtitle_explore =>
      'Exploração de personagens e conteúdo do jogo';

  @override
  String get help_subtitle_care => 'Companhia carinhosa e cuidados diários';

  @override
  String get help_subtitle_general => 'Recursos comuns e instruções de uso';

  @override
  String get chat_interact_fun => 'Atividades divertidas';

  @override
  String get memo_notification_permission_missing =>
      'As notificações ainda não estão ativadas. O lembrete será salvo, mas nenhum alerta do sistema será exibido.';

  @override
  String memo_saved_with_reminder(String characterName) {
    return 'Lembrete salvo. $characterName vai lembrar você!';
  }

  @override
  String get memo_saved_without_notification =>
      'O lembrete foi salvo, mas as notificações ainda não estão ativadas.';

  @override
  String memo_updated_with_reminder(String characterName) {
    return 'Lembrete atualizado. $characterName vai lembrar você!';
  }

  @override
  String get memo_updated_without_notification =>
      'O lembrete foi atualizado, mas a permissão para notificações não está disponível no momento.';

  @override
  String memo_load_error(String error) {
    return 'Ocorreu um erro ao carregar os dados: $error';
  }

  @override
  String get story_summary_content_required =>
      'O conteúdo da história não pode ficar vazio';

  @override
  String get story_summary_edit_hint => 'Escreva a história de vocês...';

  @override
  String get profile_section_basic_info => 'Informações básicas';

  @override
  String get profile_section_about_me => 'Sobre mim';

  @override
  String get dice_duel_you => 'Você';

  @override
  String get dice_duel_result_saved => 'Resultado do duelo salvo!';

  @override
  String get dice_duel_rolling => 'Reunindo energia cósmica...';

  @override
  String get butterfly_loading_connecting => 'Conectando-se ao tempo...';

  @override
  String get character_block_login_required =>
      'Entre na sua conta antes de bloquear um personagem';

  @override
  String get character_block_self_forbidden =>
      'Você não pode bloquear um personagem que criou';

  @override
  String get character_block_title => 'Bloquear personagem';

  @override
  String character_block_confirm_message(String characterName) {
    return 'Tem certeza de que deseja bloquear “$characterName”?\n\nApós o bloqueio, este personagem não aparecerá mais em conteúdos recomendados, como Encontros e Momentos.';
  }

  @override
  String get character_block_confirm => 'Confirmar bloqueio';

  @override
  String character_block_success(String characterName) {
    return '“$characterName” foi bloqueado';
  }

  @override
  String get character_block_failed =>
      'Não foi possível bloquear o personagem. Tente novamente mais tarde';

  @override
  String get character_unblock_success => 'Personagem desbloqueado';

  @override
  String get character_unblock_failed =>
      'Não foi possível desbloquear o personagem. Tente novamente mais tarde';

  @override
  String get character_report_login_required =>
      'Entre na sua conta antes de denunciar um personagem';

  @override
  String get character_report_self_forbidden =>
      'Você não pode denunciar um personagem que criou';

  @override
  String get character_report_submitted =>
      'Denúncia enviada. Faremos a análise';

  @override
  String get character_report_open_failed =>
      'Não foi possível abrir a página de denúncia. Tente novamente mais tarde';

  @override
  String chat_loader_error(String error) {
    return 'Falha ao carregar: $error';
  }

  @override
  String get announcement_connection_failed =>
      'Falha na conexão. Tente novamente mais tarde';

  @override
  String get announcement_latest => 'Mais recente';

  @override
  String announcement_published_at(String date) {
    return 'Data de publicação: $date';
  }

  @override
  String get announcement_operations_team =>
      'Equipe de Operações do LoveyDovey';

  @override
  String get legal_creator_guidelines => 'Diretrizes para Criadores';

  @override
  String get legal_refresh => 'Atualizar';

  @override
  String get legal_page_load_failed => 'Falha ao carregar a página';

  @override
  String get legal_check_connection_retry =>
      'Verifique sua conexão com a internet e tente novamente.';

  @override
  String get legal_reload => 'Recarregar';

  @override
  String get chat_web_purchase_unavailable =>
      'As compras não estão disponíveis na versão web no momento. Use o aplicativo LoveyDovey para comprar Pontos Flor ou uma assinatura.';

  @override
  String get chat_dont_show_again => 'Não mostrar novamente';

  @override
  String get chat_menu_save_transcript => 'Salvar histórico da conversa';

  @override
  String get chat_menu_reply_model => 'Modelo de resposta';

  @override
  String get chat_reply_model_menu_tip =>
      'O modelo de resposta mudou de lugar! Agora você pode encontrá-lo no menu no canto superior direito.';

  @override
  String get defaultProfileName => 'Perfil padrão';

  @override
  String get creator_social_links_manage => 'Gerenciar links sociais';

  @override
  String get creator_social_links_title => 'Links pessoais e sociais';

  @override
  String get creator_social_links_hint =>
      'Adicione os links que deseja exibir publicamente na sua página de criador. Os campos não preenchidos não serão exibidos.';

  @override
  String get creator_social_links_website => 'Site pessoal';

  @override
  String get creator_social_links_saved => 'Links sociais salvos';

  @override
  String get creator_social_links_load_failed =>
      'Não foi possível carregar os links sociais. Tente novamente mais tarde';

  @override
  String get creator_social_links_save_failed =>
      'Não foi possível salvar os links sociais. Tente novamente mais tarde';

  @override
  String get creator_social_links_open_failed =>
      'Não foi possível abrir este link';

  @override
  String get chat_regenerate_bottom_tip =>
      '“Regenerar” foi movido para cá! Use este botão quando quiser uma resposta diferente.';

  @override
  String get chat_continue_bottom_tip =>
      '“Continuar” foi movido para cá! Use este botão quando quiser que o personagem continue falando.';

  @override
  String get languageSelectionSubtitle =>
      'Escolha o idioma com que você se sente mais à vontade';

  @override
  String get chatStatusBarTitle => 'Status';

  @override
  String get chatStatusBarSubtitle =>
      'Escolha as informações que deseja exibir no chat';

  @override
  String get chatStatusMood => 'Humor';

  @override
  String get chatStatusOutfit => 'Roupa';

  @override
  String get chatStatusRelationship => 'Relação';

  @override
  String get chatStatusThought => 'Pensamentos';

  @override
  String get chatStatusWeather => 'Clima';

  @override
  String get chatStatusCurrentState => 'Estado atual';

  @override
  String get chatStatusAction => 'Ação';

  @override
  String get chatStatusAffinity => 'Afinidade';

  @override
  String get chatPreferenceTitle => 'Preferências do chat';

  @override
  String get chatPreferenceSubtitle =>
      'Estas configurações se aplicam apenas a este chat e continuam ativas até você alterá-las ou apagá-las.';

  @override
  String get chatPreferenceHint =>
      'Por exemplo:\\nNão me chame de amor\\nResponda de forma mais curta\\nNão adicione com frequência ações ou expressões por mim';

  @override
  String get chatPreferenceClear => 'Limpar';

  @override
  String get chatSettingsDone => 'Concluir';

  @override
  String get chat_mode_resonance => 'Ressonância';

  @override
  String get chat_mode_gemini_cost =>
      'As primeiras 10 vezes por dia são grátis, depois 1 ponto';

  @override
  String get chat_mode_gemini_desc =>
      'Ideal para conversas leves e companhia no dia a dia.';

  @override
  String get chat_mode_story_cost => '5 pontos';

  @override
  String get chat_mode_immersive_cost => '7 pontos';

  @override
  String get chat_mode_resonance_cost => '10 pontos';

  @override
  String get chat_mode_resonance_desc =>
      'Aprofunda com mais nuance as emoções, a tensão do relacionamento e as reações do personagem.';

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
      'Usado para receber as respostas mais recentes dos personagens e lembretes do jogo.';

  @override
  String get subscription_star_contract_name =>
      'Lianlian Shiguang · Pacto Estelar';

  @override
  String moment_notification_comment_on_your_post(
      Object commentText, Object senderNickname) {
    return '$senderNickname comentou na sua publicação: “$commentText”';
  }

  @override
  String get moment_notification_new_reply_title =>
      'Nova resposta na sua publicação! 💬';

  @override
  String get moment_notification_character_popularity_title =>
      'A popularidade do personagem disparou! 🔥';

  @override
  String get font_size_small => 'Pequeno';

  @override
  String get font_size_standard => 'Padrão';

  @override
  String get font_size_slightly_large => 'Um pouco maior';

  @override
  String get font_size_large => 'Grande';

  @override
  String get font_size_extra_large => 'Extra grande';

  @override
  String get font_selection_title => 'Fonte';

  @override
  String get font_selection_description =>
      'Escolha a fonte mais confortável para ler histórias e conversar.';

  @override
  String get font_size_title => 'Tamanho da fonte';

  @override
  String get font_selection_tagline =>
      'Escreva novamente a sua história com quem você gosta.';

  @override
  String font_selection_applied_message(Object value1) {
    return '“$value1” aplicado';
  }

  @override
  String get font_selection_local_storage_note =>
      'A fonte e o tamanho são aplicados imediatamente e salvos neste dispositivo. Ao restaurar a aparência padrão, voltarão para “Shiguang Serif + Padrão”.';

  @override
  String get inbox_customer_service_report => 'Relatório ao suporte';

  @override
  String get inbox_content_text_message_player_title_send =>
      'Título enviado pelo jogador';

  @override
  String get inbox_content_text_message_player_content_send =>
      'Conteúdo enviado pelo jogador';

  @override
  String avatar_frame_equipped_message(Object value1) {
    return '“$value1” equipado';
  }

  @override
  String get avatar_frame_unequip_frame_snackbar =>
      'Moldura de avatar removida';

  @override
  String get avatar_frame_unequip_frame_message_event =>
      'Moldura de avatar do evento';

  @override
  String get avatar_frame_message => 'Moldura de avatar';

  @override
  String avatar_frame_load_failed(Object value1) {
    return 'Falha ao carregar molduras de avatar: $value1';
  }

  @override
  String get avatar_frame_parse_frames_message_select =>
      'Escolha a moldura de avatar que deseja usar';

  @override
  String get avatar_frame_parse_frames_message_event =>
      'As molduras de avatar obtidas em eventos ficam guardadas permanentemente e podem ser trocadas ou removidas a qualquer momento.';

  @override
  String get avatar_frame_parse_frames_title => 'Não usar moldura de avatar';

  @override
  String get avatar_frame_parse_frames_subtitle_avatar =>
      'Mostrar avatar original';

  @override
  String get avatar_frame_parse_frames_message_event_shop_redeem_current =>
      'Você ainda não possui molduras de avatar.\nAs molduras resgatadas na loja do evento aparecerão aqui.';

  @override
  String get avatar_frame_parse_frames_message_event_variant_b =>
      'Moldura de avatar limitada do evento';

  @override
  String get background_settings_message => 'Fundos limitados';

  @override
  String get background_title_exclusive_photo_current =>
      'Ainda não há fotos exclusivas';

  @override
  String get background_subtitle_unlock_character_photo =>
      'As fotos do personagem desbloqueadas mais tarde aparecerão aqui.';

  @override
  String get background_title_login => 'Entre para ver os fundos limitados';

  @override
  String get background_subtitle_redeem_chat_event =>
      'Os fundos de chat obtidos em eventos ficam salvos aqui.';

  @override
  String get background_title => 'Você ainda não obteve fundos limitados';

  @override
  String get background_subtitle_event_shop_redeem_chat =>
      'Os fundos de chat resgatados na loja do evento aparecerão aqui.';

  @override
  String get background_is_limited_background_type_message_chat_event =>
      'Fundo de chat limitado do evento';

  @override
  String background_is_limited_background_type_message_current_chat(
      Object value1) {
    return 'Definir “$value1” como fundo do chat atual?';
  }

  @override
  String character_edit_message_character_settings(Object value1) {
    return '[Personalidade e configurações da personagem]\n$value1';
  }

  @override
  String character_edit_message(Object value1) {
    return '[Tom e estilo de fala]\n$value1';
  }

  @override
  String character_edit_message_variant_b(Object value1) {
    return '[Interações sociais e com o ambiente]\n$value1';
  }

  @override
  String character_edit_save_to_draft_message_current_character(Object value1) {
    return 'Personagem principal atual: 【$value1】\n';
  }

  @override
  String character_edit_message_back(Object result) {
    return '🚪 Voltando à ProfilePage original: $result';
  }

  @override
  String character_edit_save_character_message(Object value1) {
    return '📦 Preparando a migração de $value1 fragmentos de memória:';
  }

  @override
  String character_edit_message_complete(Object value1) {
    return '✅ Migração de $value1 fragmentos de memória concluída';
  }

  @override
  String character_edit_preload_first_voice_sample_message_background_start(
      Object voiceId) {
    return '⏳ Iniciando o pré-carregamento em segundo plano da primeira Voice: $voiceId';
  }

  @override
  String get character_edit_preload_first_voice_sample_message_update =>
      '⚠️ Lista de Voice atualizada; resultados antigos de pré-carregamento ignorados';

  @override
  String
      get character_edit_preload_first_voice_sample_message_background_complete =>
          '✅ Pré-carregamento em segundo plano da primeira Voice concluído';

  @override
  String get character_edit_preload_first_voice_sample_message_failed =>
      '⚠️ Falha ao pré-carregar a primeira Voice:';

  @override
  String character_edit_preload_first_voice_sample_message(Object value1) {
    return '✅ matchVoiceFromBank retornou: $value1';
  }

  @override
  String get character_edit_error_voice =>
      'Formato de resposta do serviço de voz inválido';

  @override
  String get character_edit_error_voice_variant_b =>
      'O serviço de voz não retornou previews';

  @override
  String character_edit_message_success_voice_match(Object value1) {
    return '✅ $value1 vozes correspondentes encontradas no Voice Bank';
  }

  @override
  String get character_edit_message_failed_match =>
      '========== Falha na correspondência do Voice Bank ==========';

  @override
  String get character_edit_message_error_match =>
      '========== Erro desconhecido de correspondência do Voice Bank ==========';

  @override
  String get character_edit_preview_voice_sample_error_preview =>
      'Formato de resposta do serviço de prévia inválido';

  @override
  String get character_edit_preview_voice_sample_error_preview_variant_b =>
      'Os dados de áudio da prévia estão vazios';

  @override
  String get character_edit_preview_voice_sample_error_failed_preview =>
      'Falha ao analisar o áudio da prévia';

  @override
  String get character_edit_test_voice_settings_message_failed =>
      '========== Falha em testVoiceSettings ==========';

  @override
  String character_edit_confirm_voice_selection_message_selected(
      Object realVoiceId) {
    return '✅ Voice ID real selecionado: $realVoiceId';
  }

  @override
  String
      get character_edit_confirm_voice_selection_message_save_failed_select =>
          '========== Falha ao salvar a seleção do Voice Bank ==========';

  @override
  String
      get character_edit_confirm_voice_selection_message_failed_voice_selected =>
          '========== Falha ao selecionar a voz do Voice Bank ==========';

  @override
  String get character_to_map_message_creator => 'Criador misterioso';

  @override
  String get character_get_character_by_id_message_load_background_story =>
      'Carregando história de fundo...';

  @override
  String get character_get_character_by_id_message_sync =>
      'Sincronizando história inicial...';

  @override
  String get character_get_character_by_id_message =>
      'Preparando a primeira fala...';

  @override
  String get character_get_character_by_id_message_background =>
      'Carregando fundo...';

  @override
  String get character_get_character_by_id_message_load =>
      'Carregando universo...';

  @override
  String get character_get_character_by_id_message_load_settings =>
      'Carregando configurações principais do personagem...';

  @override
  String get character_get_character_by_id_message_variant_b =>
      'Carregando personalidade...';

  @override
  String get character_get_character_by_id_message_appearance =>
      'Carregando descrição da aparência...';

  @override
  String get character_get_character_by_id_message_variant_c =>
      'Carregando estilo de fala...';

  @override
  String get character_get_character_by_id_message_load_variant_b =>
      'Ainda não carregado';

  @override
  String get character_get_character_by_id_message_variant_d => 'Desconhecido';

  @override
  String get character_get_character_by_id_message_load_variant_c =>
      'Carregando exemplos de diálogo...';

  @override
  String get character_get_character_by_id_message_variant_e =>
      'Primeiro encontro';

  @override
  String get character_get_character_by_id_message_variant_f => 'Conhecidos';

  @override
  String get character_get_character_by_id_message_variant_g => 'Flertando';

  @override
  String get chat_input_message_sticker => 'Sticker';

  @override
  String get chat_text =>
      'Você atingiu o limite de conversas casuais gratuitas de hoje';

  @override
  String get chat_message_flowers_today_continue =>
      'Você já usou as 10 conversas casuais gratuitas de hoje.\n\nA partir de agora, cada conversa casual custa 1 Flor. Deseja continuar?';

  @override
  String get chat_text_continue => 'Aceitar e continuar';

  @override
  String get chat_empty_message_label_current_sticker =>
      'Nenhum sticker está disponível no momento.';

  @override
  String get chat_empty_message_label_sticker =>
      'Ainda não há stickers usados recentemente';

  @override
  String get chat_empty_message_label_sticker_variant_b =>
      'Ainda não há stickers favoritos';

  @override
  String get chat_empty_message_label_current_sticker_variant_b =>
      'Nenhum sticker está disponível no momento';

  @override
  String get chat_empty_message_sticker => 'Meus stickers';

  @override
  String get chat_empty_message => 'Usados recentemente';

  @override
  String get chat_empty_message_variant_b => 'Favoritos';

  @override
  String get chat_send_sticker_message_current_unavailable_sticker =>
      'Este sticker não está disponível no momento';

  @override
  String chat_message_theater(Object sceneTitle) {
    return '—— Teatro・$sceneTitle ——';
  }

  @override
  String get chat_handle_regenerate_button_message_character_reply_again =>
      'A resposta anterior do personagem será gerada novamente.';

  @override
  String creator_profile_reason_tile_message_report_select_reason(
      Object creatorName) {
    return 'Escolha o motivo para denunciar “$creatorName”:';
  }

  @override
  String get widget_key_message => 'Status';

  @override
  String get widget_key_message_variant_b => 'Localização';

  @override
  String get widget_label_character => 'Ainda não há status do personagem';

  @override
  String get widget_format_post_time_label_moment_latest =>
      'Publicação mais recente';

  @override
  String get widget_format_post_time_label_update_moment =>
      'Acabou de atualizar uma publicação';

  @override
  String widget_format_post_time_label_minutes_ago_update_moment(
      Object value1) {
    return 'Atualizou uma publicação há $value1 minutos';
  }

  @override
  String widget_format_post_time_label_hours_ago_update_moment(Object value1) {
    return 'Atualizou uma publicação há $value1 horas';
  }

  @override
  String get widget_format_post_time_label_update_moment_days =>
      'Atualizou uma publicação ontem';

  @override
  String widget_format_post_time_label_update_moment_days_ago(Object value1) {
    return 'Atualizou uma publicação há $value1 dias';
  }

  @override
  String widget_format_post_time_label_update_moment_variant_b(
      Object value1, Object value2) {
    return 'Atualizou uma publicação em $value1/$value2';
  }

  @override
  String get widget_format_post_time_message_share_photo =>
      'Compartilhou uma foto';

  @override
  String get widget_format_post_time_message_update_moment =>
      'Publicou uma atualização';

  @override
  String get widget_format_post_time_message_current_character_moment =>
      'Ainda não há publicações do personagem';

  @override
  String get widget_extract_daily_quote_message => 'Localização:';

  @override
  String get widget_format_daily_quote_time_message_today =>
      'Ainda não há uma frase para hoje';

  @override
  String get widget_load_period_care_state_message_today =>
      '“Não se force demais hoje. Eu fico com você e vamos com calma.”';

  @override
  String widget_load_period_care_state_message_period_days(Object dayCount) {
    return 'Dia $dayCount da menstruação';
  }

  @override
  String get widget_load_period_care_state_message_days =>
      '“Nos próximos dias, tente descansar um pouco mais cedo. Não se desgaste.”';

  @override
  String get widget_load_period_care_state_message_today_start =>
      'Previsto para começar hoje';

  @override
  String widget_load_period_care_state_message_days_variant_b(
      Object daysUntil) {
    return 'Previsto em $daysUntil dias';
  }

  @override
  String get widget_load_period_care_state_message_today_variant_b =>
      '“Você se esforçou muito. Cuide bem de si hoje.”';

  @override
  String get widget_load_period_care_state_message_period_end =>
      'A menstruação acabou de terminar';

  @override
  String get widget_load_period_care_state_message_today_variant_c =>
      '“Lembre-se de cuidar bem de si hoje também.”';

  @override
  String get widget_load_period_care_state_message_current_reminder =>
      'Nenhum lembrete especial do ciclo no momento';

  @override
  String get widget_load_period_care_state_message =>
      'Ainda não há registros suficientes do ciclo';

  @override
  String get widget_parse_character_birthday_message => 'Ano';

  @override
  String get widget_parse_character_birthday_message_variant_b => 'Mês';

  @override
  String get widget_build_birthday_countdown_lines_message_character_birthday =>
      'Aniversário do personagem';

  @override
  String get widget_build_birthday_countdown_lines_message_birthday_settings =>
      'Aniversário não definido';

  @override
  String widget_build_birthday_countdown_lines_message_birthday_countdown(
      Object birthdayLabel) {
    return 'Até o aniversário dele・$birthdayLabel';
  }

  @override
  String get widget_build_birthday_countdown_lines_message_today => 'É hoje';

  @override
  String widget_build_birthday_countdown_lines_message_days(Object days) {
    return 'Faltam $days dias';
  }

  @override
  String get widget_build_birthday_countdown_lines_message =>
      'Desde que se conheceram';

  @override
  String get widget_build_birthday_countdown_lines_message_variant_b =>
      'Ainda não há registro do encontro';

  @override
  String widget_build_birthday_countdown_lines_message_days_variant_b(
      Object value1) {
    return '$value1 dias';
  }

  @override
  String get widget_build_birthday_countdown_lines_message_variant_c =>
      'Dia importante';

  @override
  String get widget_build_birthday_countdown_lines_message_date_select =>
      'Nenhuma data selecionada';

  @override
  String widget_build_birthday_countdown_lines_message_elapsed_days(
      Object value1) {
    return 'Há $value1 dias';
  }

  @override
  String get widget_settings_remove_title_character_latest =>
      'Publicação mais recente do personagem';

  @override
  String get widget_settings_remove_subtitle_moment_latest =>
      'Veja a atualização mais recente dele sem abrir o app.';

  @override
  String get widget_settings_remove_title_period =>
      'Acompanhamento durante a menstruação';

  @override
  String get widget_settings_remove_subtitle_character_end =>
      'Um pouco mais de carinho do personagem antes, durante e depois da menstruação.';

  @override
  String get widget_settings_remove_title => 'Frase de hoje';

  @override
  String get widget_settings_remove_subtitle_days =>
      'Todos os dias, uma frase estará esperando por você na tela inicial.';

  @override
  String get widget_settings_remove_title_reminder =>
      'Aniversários / Lembretes';

  @override
  String get widget_settings_remove_subtitle_character_birthday_reminder =>
      'Lembrem juntos o dia em que se conheceram e os aniversários, e deixe o personagem lembrar você das coisas importantes.';

  @override
  String get widget_settings_remove_title_character => 'Status do personagem';

  @override
  String get widget_settings_remove_subtitle_chat_latest_mood =>
      'Leve para a tela inicial o humor, status e localização mais recentes do chat.';

  @override
  String get widget_settings_size_label => 'Médio';

  @override
  String get widget_settings_size_label_message_send =>
      'A solicitação para adicionar à tela inicial foi enviada.';

  @override
  String get widget_settings_size_label_message_try_again_later_failed =>
      'Falha ao adicionar à tela inicial. Tente novamente mais tarde.';

  @override
  String get widget_settings_edit_saved_widget_message_character_reminder_again =>
      'O antigo “Lembrete de tarefas do personagem” foi incorporado a “Aniversários / Lembretes”. Crie-o novamente.';

  @override
  String get widget_settings_delete_saved_widget_title_delete_small =>
      'Excluir widget?';

  @override
  String
      widget_settings_delete_saved_widget_message_stop_display_long_press_home_after_delete(
          Object value1, Object value2) {
    return 'Deseja excluir “$value1・$value2”?\n\nApós a exclusão, este widget deixará de mostrar conteúdo do personagem e orientará o jogador a pressionar e segurar a tela inicial para removê-lo.';
  }

  @override
  String get widget_settings_delete_saved_widget_message_delete_settings_small =>
      'As configurações do widget foram excluídas; o widget correspondente na tela inicial foi desativado.';

  @override
  String get widget_settings_message_desktop_widget =>
      'Widgets da tela inicial';

  @override
  String get widget_settings_message_character_days =>
      'Deixe seu personagem favorito acompanhar você todos os dias.';

  @override
  String get widget_settings_message_small => 'Meus widgets';

  @override
  String get widget_settings_message_desktop_widget_variant_b =>
      'Ainda não há widgets na tela inicial';

  @override
  String get widget_settings_message_character_reminder =>
      'Escolha um personagem favorito e mostre seus lembretes, publicações ou status na tela inicial.';

  @override
  String widget_settings_message_size(Object value1) {
    return 'Tamanho $value1';
  }

  @override
  String get widget_settings_tooltip => 'Adicionar à tela inicial';

  @override
  String get widget_settings_tooltip_small => 'Editar widget';

  @override
  String get widget_settings_tooltip_delete_small => 'Excluir widget';

  @override
  String get widget_settings_message_desktop_widget_variant_c =>
      'Adicionar widget à tela inicial';

  @override
  String get widget_settings_message_character_photo_content_select_small =>
      'Cada widget pode escolher de forma independente o personagem, a foto do personagem e o conteúdo exibido. Você também pode colocar vários personagens ao mesmo tempo na tela inicial.';

  @override
  String get widget_settings_desktop_type_selection_message_select_small =>
      'Escolher widget';

  @override
  String get widget_settings_desktop_type_selection_message_select =>
      'Primeiro escolha como deseja que o personagem acompanhe você na tela inicial.';

  @override
  String
      get widget_settings_go_to_photo_step_message_try_again_later_failed_load_character_photo =>
          'Falha ao carregar as fotos do personagem. Tente novamente mais tarde.';

  @override
  String get widget_settings_message_character_select => 'Escolher personagem';

  @override
  String get widget_settings_message_character_friend_days =>
      'Somente personagens adicionados como amigos ou com quem você já conversou são exibidos.';

  @override
  String get widget_settings_hint_character_search => 'Pesquisar personagens';

  @override
  String get widget_settings_message_try_again_later_failed_load_character =>
      'Falha ao carregar personagens. Tente novamente mais tarde.';

  @override
  String get widget_settings_message_current_character_chat_friend_add =>
      'Não há personagens correspondentes no momento. Converse primeiro com um personagem ou adicione-o como amigo.';

  @override
  String get widget_settings_message_character_photo_select =>
      'Próximo・Escolher foto do personagem';

  @override
  String
      get widget_settings_desktop_photo_selection_message_character_photo_select =>
          'Escolher foto do personagem';

  @override
  String
      widget_settings_desktop_photo_selection_message_current_affection_unlocked_photo(
          Object value1) {
    return 'Afinidade atual $value1・Fotos desbloqueadas podem ser usadas diretamente.';
  }

  @override
  String
      get widget_settings_desktop_photo_selection_message_current_character_photo =>
          'Este personagem não tem fotos disponíveis no momento.';

  @override
  String
      widget_settings_desktop_photo_selection_message_required_affection_unlock_photo(
          Object value1) {
    return 'É necessária afinidade $value1 para desbloquear esta foto.';
  }

  @override
  String get widget_settings_message_photo_public => 'Foto pública';

  @override
  String widget_settings_message_unlock(Object value1) {
    return 'Desbloqueia com afinidade $value1';
  }

  @override
  String widget_settings_message_unlocked(Object value1) {
    return 'Desbloqueada・Afinidade $value1';
  }

  @override
  String get widget_settings_message_content_settings =>
      'Próximo・Configurar conteúdo exibido';

  @override
  String get widget_settings_open_preview_message_player_select =>
      'Selecione primeiro um evento / tarefa criado por um jogador.';

  @override
  String get widget_settings_pick_custom_memo_event_message_login_account =>
      'Entre na sua conta primeiro.';

  @override
  String
      get widget_settings_pick_custom_memo_event_message_memo_current_character =>
          'Este personagem ainda não tem eventos / anotações.';

  @override
  String get widget_settings_pick_custom_memo_event_message_player_select =>
      'Selecionar evento criado pelo jogador';

  @override
  String get widget_settings_message_try_again_later_failed_load =>
      'Falha ao carregar eventos. Tente novamente mais tarde.';

  @override
  String get widget_settings_message_content_settings_variant_b =>
      'Configurar conteúdo exibido';

  @override
  String get widget_settings_subtitle_content =>
      'Ajuste o que deseja ver na tela inicial.';

  @override
  String get widget_settings_message_small_variant_b =>
      'Próximo・Pré-visualizar widget';

  @override
  String get widget_settings_title => 'Exibição de publicações';

  @override
  String get widget_settings_title_variant_b => 'Mostrar imagem da publicação';

  @override
  String get widget_settings_title_variant_c => 'Mostrar número de curtidas';

  @override
  String get widget_settings_title_comment => 'Mostrar número de comentários';

  @override
  String get widget_settings_title_variant_d => 'Privacidade e companhia';

  @override
  String get widget_settings_title_variant_e => 'Modo de privacidade';

  @override
  String get widget_settings_subtitle_period_character =>
      'Na tela inicial, mostra apenas o cuidado do personagem sem exibir diretamente informações sobre a menstruação.';

  @override
  String get widget_settings_title_variant_f => 'Modo detalhado';

  @override
  String get widget_settings_subtitle_end =>
      'Pode mostrar estados do ciclo como próximo, em andamento ou recém-terminado.';

  @override
  String get widget_settings_title_variant_g => 'Mostrar status do ciclo';

  @override
  String get widget_settings_title_time => 'Mostrar hora';

  @override
  String get widget_settings_title_update => 'Método de atualização';

  @override
  String get widget_settings_message_update_days => 'Atualizar uma vez por dia';

  @override
  String get widget_settings_message_update =>
      'Atualizar sempre que o app for aberto';

  @override
  String get widget_settings_text_update => 'Atualizar após abrir o app';

  @override
  String get widget_settings_title_content => 'Conteúdo de aniversário';

  @override
  String get widget_settings_title_days => 'Dias desde o encontro';

  @override
  String get widget_settings_subtitle_character_today_days =>
      'Mostra quantos dias se passaram desde que você e o personagem se conheceram.';

  @override
  String get widget_settings_subtitle_character_birthday =>
      'Mostra quanto tempo falta para o aniversário do personagem.';

  @override
  String get widget_settings_title_player =>
      'Evento / tarefa criado pelo jogador';

  @override
  String get widget_settings_message_memo_character_select_reminder =>
      'Escolha um evento ou tarefa nas anotações / lembretes deste personagem.';

  @override
  String widget_settings_message_selected(Object _selectedMemoContent) {
    return 'Selecionado: $_selectedMemoContent';
  }

  @override
  String get widget_settings_message_select => 'Selecione até 3 itens';

  @override
  String get widget_settings_message_character =>
      'O status do personagem pode mostrar até 3 itens.';

  @override
  String get widget_settings_message_small_variant_c => 'Pré-visualizar widget';

  @override
  String get widget_settings_title_confirm => 'Confirmação final';

  @override
  String get widget_settings_subtitle_large =>
      'Veja primeiro aproximadamente como ficará na tela inicial.';

  @override
  String get widget_settings_title_size => 'Tamanho';

  @override
  String get widget_settings_title_variant_h => 'Layout';

  @override
  String get widget_settings_label_photo => 'Foto em tela cheia';

  @override
  String get widget_settings_label_character => 'Cartão do personagem';

  @override
  String get widget_settings_message_sync => 'Sincronizando…';

  @override
  String get widget_settings_message_desktop_widget_add =>
      'Adicionar widget à tela inicial';

  @override
  String get widget_settings_sample_lines_message_today_end =>
      '“Hoje terminei um pouco mais cedo do que esperava.”';

  @override
  String get widget_settings_sample_lines_message_days =>
      '“Não se force demais nos próximos dias.”';

  @override
  String get widget_settings_sample_lines_message_period =>
      'Menstruação em andamento';

  @override
  String get widget_settings_sample_lines_message_today =>
      '“Descanse um pouco mais hoje.”';

  @override
  String get widget_settings_sample_lines_message_today_variant_b =>
      '“Não esqueça de comer direito hoje também.”';

  @override
  String get widget_settings_sample_lines_label_birthday_countdown =>
      'Até o aniversário dele';

  @override
  String get widget_settings_sample_lines_label_days => 'Faltam 12 dias';

  @override
  String get widget_settings_sample_lines_label_days_variant_b => '128 dias';

  @override
  String get widget_settings_sample_lines_message_mood =>
      'Humor｜Um pouco cansado';

  @override
  String get widget_settings_sample_lines_message_end =>
      'Status｜Acabou de terminar o trabalho';

  @override
  String get widget_settings_sample_lines_message =>
      'Localização｜Embaixo do escritório';

  @override
  String get widget_settings_sample_lines_message_variant_b =>
      'Relacionamento｜Amor';

  @override
  String get widget_settings_sample_lines_message_variant_c =>
      'Roupa｜Suéter de tricô cinza-claro';

  @override
  String get widget_settings_sample_lines_message_days_variant_b =>
      'Clima｜Um pouco fresco';

  @override
  String get widget_settings_sample_lines_message_variant_d =>
      'Pensamento｜Quero ver você mais cedo';

  @override
  String get widget_settings_sample_lines_message_variant_e =>
      'Ação｜Arrumando a mesa';

  @override
  String get widget_settings_sample_lines_message_affection =>
      'Afinidade｜Tranquila e próxima';

  @override
  String get edit_profile_message => 'Decoração do perfil';

  @override
  String get edit_profile_message_current => 'Não está em uso';

  @override
  String
      get event_memory_character_load_characters_message_login_character_select =>
          'Entre na sua conta antes de escolher um personagem';

  @override
  String get event_memory_character_center_message_memory_select =>
      'Escolha com quem deseja guardar esta lembrança';

  @override
  String get event_memory_character_center_message_character_friend_add =>
      'Somente personagens criados por você e personagens adicionados como amigos aparecerão aqui.';

  @override
  String get event_memory_character_center_message_current_character_select =>
      'Nenhum personagem está disponível para seleção no momento';

  @override
  String get event_memory_character_center_message_public_character_character_friend_add =>
      'Crie seu próprio personagem ou adicione primeiro um personagem público de que goste como amigo.';

  @override
  String get event_memory_character_message_character_select =>
      'Selecione primeiro um personagem';

  @override
  String event_memory_character_message_continue(Object value1) {
    return 'Continuar com $value1';
  }

  @override
  String get event_memory_character_card_message_private => 'Meu・Privado';

  @override
  String get event_memory_character_error_label_load_again => 'Recarregar';

  @override
  String
      get event_memory_collection_show_collection_intro_if_needed_message_collection =>
          'Coleção Shiguang';

  @override
  String
      get event_memory_collection_show_collection_intro_if_needed_message_collection_content =>
          'Esta é a sua lista de coleção, onde você pode ver tudo o que salvou.';

  @override
  String get event_memory_collection_text_collection_login =>
      'Entre para ver sua coleção';

  @override
  String get event_memory_collection_message_memory => 'Lembranças';

  @override
  String get event_memory_collection_message_chat_background =>
      'Fundos de chat';

  @override
  String get event_memory_collection_message_avatar_frame_collection =>
      'Ainda não há molduras de avatar colecionadas';

  @override
  String get event_memory_collection_message_avatar_frame =>
      'As molduras de avatar limitadas que você obtiver depois aparecerão aqui.';

  @override
  String get event_memory_collection_message_collection_sticker =>
      'Ainda não há stickers colecionados';

  @override
  String get event_memory_collection_message_sticker =>
      'Os stickers que você coletar depois serão guardados aqui.';

  @override
  String get event_memory_collection_message_collection_chat_background =>
      'Ainda não há fundos de chat colecionados';

  @override
  String get event_memory_collection_message_chat_background_variant_b =>
      'Os fundos de chat limitados que você obtiver depois aparecerão aqui.';

  @override
  String get event_memory_collection_tab_title_collection_temporary =>
      'Não foi possível carregar a coleção no momento';

  @override
  String get event_memory_collection_tab_title_collection_memory =>
      'Ainda não há lembranças colecionadas';

  @override
  String get event_memory_collection_tab_subtitle_limited_memory_complete =>
      'Depois de concluir uma lembrança limitada, você pode guardar seus momentos favoritos aqui.';

  @override
  String get event_memory_collection_item_card_label => 'Item limitado';

  @override
  String get event_memory_collection_confirm_delete_owned_item_message_delete =>
      'Excluir item limitado?';

  @override
  String
      event_memory_collection_confirm_delete_owned_item_message_after_delete_unavailable(
          Object _itemTypeLabel) {
    return 'Após a exclusão, você não poderá mais usar este $_itemTypeLabel,';
  }

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_collection =>
          'e ele também não aparecerá mais na “Coleção Shiguang”.\n\n';

  @override
  String get event_memory_collection_confirm_delete_owned_item_message_unavailable =>
      'Isso significa que você abrirá mão do item limitado obtido desta vez, e esta ação não pode ser desfeita.\n\n';

  @override
  String
      event_memory_collection_confirm_delete_owned_item_message_delete_variant_b(
          Object value1) {
    return 'Tem certeza de que deseja excluir “$value1”?';
  }

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_delete_variant_c =>
          'Item limitado excluído';

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_not_found_delete =>
          'Este item limitado não foi encontrado e talvez já tenha sido excluído';

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_collection_current_delete =>
          'Esta coleção não pode ser excluída no momento';

  @override
  String get event_memory_collection_show_preview_message =>
      'Preparando imagem';

  @override
  String get event_memory_collection_show_preview_message_failed_load =>
      'Falha ao carregar imagem';

  @override
  String get event_memory_collection_save_to_gallery_message_save_current =>
      'A versão web atualmente não permite salvar diretamente na galeria do celular';

  @override
  String get event_memory_collection_save_to_gallery_message_save_memory =>
      'É necessária permissão da galeria para salvar esta lembrança';

  @override
  String get event_memory_collection_save_to_gallery_message_memory =>
      'A imagem da lembrança ainda não está pronta. Tente novamente.';

  @override
  String get event_memory_collection_save_to_gallery_message_failed_memory =>
      'Falha ao gerar a imagem da lembrança';

  @override
  String get event_memory_collection_save_to_gallery_message_save =>
      'Salvo na galeria do celular ♡';

  @override
  String
      get event_memory_collection_save_to_gallery_message_save_confirm_failed =>
          'Falha ao salvar. Verifique a permissão da galeria e tente novamente.';

  @override
  String
      get event_memory_collection_delete_collection_title_collection_cancel =>
          'Remover da coleção?';

  @override
  String get event_memory_collection_delete_collection_message_collection_cancel_memory =>
      'Após remover da coleção, esta lembrança não aparecerá mais na “Coleção Shiguang”.\n\nTem certeza de que deseja removê-la?';

  @override
  String
      get event_memory_collection_delete_collection_message_try_again_later_collection_cancel_failed =>
          'Falha ao remover da coleção. Tente novamente mais tarde.';

  @override
  String get event_memory_collection_message_collection_memory =>
      'Coleção de lembranças';

  @override
  String get event_memory_collection_label_play => 'Reproduzir novamente';

  @override
  String get event_memory_collection_label_save => 'Salvando…';

  @override
  String get event_memory_collection_label_save_variant_b =>
      'Salvar na galeria';

  @override
  String get event_memory_collection_collected_card_message_limited_memory =>
      'Lianlian Shiguang・Lembrança limitada';

  @override
  String get event_memory_collection_create_state_message_end_story =>
      'Alguns momentos\nnão desaparecem só porque a história terminou.';

  @override
  String get event_memory_collection_text_collection =>
      'Esta lembrança salva não tem nenhuma Scene que possa ser reproduzida novamente';

  @override
  String get event_memory_collection_message => 'Pular';

  @override
  String get event_memory_collection_message_end => 'Toque para terminar';

  @override
  String get event_memory_collection_message_continue => 'Toque para continuar';

  @override
  String get event_memory_collection_message_variant_b =>
      'Toque para mostrar o texto completo';

  @override
  String get event_memory_collection_collected_label_collection =>
      'Acabou de ser salva';

  @override
  String get event_memory_collection_collected_item_label_collection_date =>
      'Data da coleção não registrada';

  @override
  String event_memory_collection_collected_item_label_collection(
      Object day, Object month, Object value1) {
    return 'Salvo em $value1/$month/$day';
  }

  @override
  String get event_memory_text_not_found_event =>
      'Dados do evento não encontrados';

  @override
  String get event_memory_message_limited_memory_failed_load =>
      'Falha ao carregar lembranças limitadas';

  @override
  String get event_memory_as_map_label_unlocked => 'Desbloqueado';

  @override
  String event_memory_as_map_label_unlock(Object currencyIcon,
      Object currencyName, Object currentValue, Object requiredValue) {
    return 'Acumule $currencyIcon $requiredValue $currencyName para desbloquear ($currentValue / $requiredValue)';
  }

  @override
  String get event_memory_as_map_label_unlock_task_event_complete =>
      'Desbloqueia após concluir a tarefa de evento especificada';

  @override
  String get event_memory_as_map_label_redeem_unlock_event =>
      'Desbloqueia após resgatar o item de evento especificado';

  @override
  String get event_memory_as_map_label_unlock_variant_b =>
      'Ainda não desbloqueado';

  @override
  String get event_memory_hero_message =>
      'Guarde nesta estação um momento que pertença só a vocês dois.';

  @override
  String event_memory_hero_message_limited_memory(
      Object totalCount, Object unlockedCount) {
    return 'Lembranças limitadas  $unlockedCount / $totalCount';
  }

  @override
  String get event_memory_status_label_unlocked => 'Desbloqueado・Não visto';

  @override
  String get event_memory_status_label => 'Visto';

  @override
  String get event_memory_status_label_collection => 'Colecionado';

  @override
  String get event_memory_footer_label_memory_start =>
      'Você pode iniciar esta lembrança';

  @override
  String get event_memory_footer_label => 'Você pode assistir novamente';

  @override
  String get event_memory_footer_label_collection =>
      'Salvo na Coleção Shiguang';

  @override
  String get event_memory_empty_message_limited_memory_event_public =>
      'Este evento ainda não publicou lembranças limitadas';

  @override
  String get event_memory_performance_finish_message_memory =>
      'Esta lembrança foi guardada.';

  @override
  String get event_memory_performance_finish_message_save_collection =>
      'As coleções permanecem no jogo. A permissão da galeria só será solicitada ao salvar no celular.';

  @override
  String get event_memory_performance_finish_message => 'Processando…';

  @override
  String get event_memory_performance_finish_message_collection_memory =>
      'Guardar esta lembrança';

  @override
  String get event_memory_performance_confirm_uncollect_memory_message_collection_cancel_memory_again_remove =>
      'Ao remover, esta lembrança será retirada da “Coleção Shiguang”. Você ainda poderá assisti-la novamente e guardá-la outra vez depois.';

  @override
  String
      get event_memory_performance_uncollect_memory_message_collection_login =>
          'Entre na sua conta antes de gerenciar as coleções';

  @override
  String
      get event_memory_performance_collect_memory_message_collection_login_memory =>
          'Entre na sua conta antes de guardar esta lembrança';

  @override
  String
      get event_memory_performance_collect_memory_message_collection_memory =>
          'Lembrança guardada ♡';

  @override
  String
      get event_memory_performance_collect_memory_message_try_again_later_collection_failed =>
          'Falha ao guardar. Tente novamente mais tarde.';

  @override
  String get event_memory_performance_text_panel_message_complete =>
      'Toque para concluir';

  @override
  String get event_memory_performance_build_performance_message => 'Pular';

  @override
  String get event_memory_performance_text_play =>
      'Nenhuma Scene disponível para reproduzir';

  @override
  String get event_memory_profile_change_profile_message_profile =>
      'Alterar perfil Shiguang';

  @override
  String get event_memory_profile_message_profile_confirm =>
      'Confirmar perfil Shiguang';

  @override
  String get event_memory_profile_center_text_profile_not_found =>
      'Nenhum perfil Shiguang utilizável encontrado';

  @override
  String get event_memory_profile_center_message_memory =>
      'Quem você será nesta lembrança?';

  @override
  String get event_memory_profile_center_message_profile_character_start =>
      'O perfil Shiguang usado mais recentemente com este personagem foi selecionado primeiro. Você pode alterá-lo antes de começar.';

  @override
  String event_memory_profile_center_message(Object value1) {
    return 'Como “$value1” com';
  }

  @override
  String event_memory_profile_center_message_memory_variant_b(Object value1) {
    return '“$value1” nesta lembrança';
  }

  @override
  String get event_memory_profile_center_label_memory_start =>
      'Iniciar lembrança';

  @override
  String get event_message_failed_load => 'Falha ao carregar dados do evento';

  @override
  String get event_message_not_found => 'Evento não encontrado';

  @override
  String get event_remaining_label => 'Evento em andamento';

  @override
  String event_remaining_label_days(Object value1) {
    return 'Faltam $value1 dias';
  }

  @override
  String event_remaining_label_hours(Object value1) {
    return 'Faltam $value1 horas';
  }

  @override
  String get event_remaining_label_end => 'Terminando em breve';

  @override
  String get event_balance_pill_tooltip_back => 'Voltar';

  @override
  String event_claim_task_message_claim_current(
      Object currency, Object reward, Object value1, Object value2) {
    return 'Você recebeu $value1 $reward $value2. Agora possui $currency';
  }

  @override
  String get event_claim_task_message_reward_claim => 'Recompensa recebida';

  @override
  String get event_claim_task_message_claim_failed => 'Falha ao receber';

  @override
  String get event_claim_task_message_task_claim =>
      'Esta tarefa já foi resgatada';

  @override
  String get event_claim_task_message_incomplete_task =>
      'A tarefa ainda não foi concluída';

  @override
  String get event_task_list_label_task_load => 'Carregando tarefas…';

  @override
  String get event_task_list_label_task_current => 'Nenhuma tarefa no momento';

  @override
  String get event_task_list_label_task_login_progress =>
      'Entre para ver o progresso das tarefas do evento';

  @override
  String get event_milestone_progress_label_reward_load =>
      'Carregando recompensas acumuladas…';

  @override
  String get event_milestone_progress_label_reward_current =>
      'Nenhuma recompensa acumulada no momento';

  @override
  String event_build_with_total_message_current(Object totalEarned) {
    return 'Atual  $totalEarned';
  }

  @override
  String get event_progress_ref_message_redeem_confirm => 'Confirmar resgate';

  @override
  String event_progress_ref_message_redeem_flowers(
      Object itemName, Object price, Object rewardAmount, Object value1) {
    return 'Usar $value1 $price para resgatar “$itemName”?\n\nApós o resgate, você receberá $rewardAmount Flores.';
  }

  @override
  String event_progress_ref_message_redeem(
      Object itemName, Object price, Object value1) {
    return 'Usar $value1 $price para resgatar “$itemName”?';
  }

  @override
  String event_progress_ref_message_redeem_success_flowers(
      Object returnedReward) {
    return 'Resgate concluído! Você recebeu $returnedReward Flores';
  }

  @override
  String event_progress_ref_message_event_collection_redeem_success_add(
      Object itemName) {
    return 'Resgate concluído! “$itemName” foi adicionado à coleção do evento';
  }

  @override
  String get event_progress_ref_message_redeem_failed => 'Falha no resgate';

  @override
  String get event_progress_ref_message_redeem_variant_b =>
      'Este item já foi resgatado';

  @override
  String get event_progress_ref_message_insufficient => 'Moeda insuficiente';

  @override
  String event_progress_ref_message_insufficient_variant_b(Object value1) {
    return '$value1 insuficiente';
  }

  @override
  String get event_progress_ref_message_redeem_variant_c => 'Resgatar';

  @override
  String get event_progress_ref_message_redeem_variant_d => 'Resgatado';

  @override
  String event_message_redeem_flowers(Object rewardAmount) {
    return 'Após o resgate, você receberá $rewardAmount Flores';
  }

  @override
  String event_message_redeem(Object redeemedCount) {
    return 'Resgatado $redeemedCount vezes';
  }

  @override
  String get event_message_event_shop_login =>
      'Entre para usar a loja do evento';

  @override
  String get event_message_redeem_current =>
      'Nenhum item disponível para resgate no momento';

  @override
  String event_shop_item_card_message_flowers(Object rewardAmount) {
    return 'Receba $rewardAmount Flores';
  }

  @override
  String get event_message_insufficient => 'Insuficiente';

  @override
  String get notification_message_player => 'Imagem anexada pelo jogador';

  @override
  String notification_message_qixi_letter(Object value1) {
    return 'Carta de Qixi de $value1';
  }

  @override
  String recommendation_remaining_label_days(Object value1) {
    return 'Faltam $value1 dias';
  }

  @override
  String recommendation_remaining_label_hours(Object value1) {
    return 'Faltam $value1 horas';
  }

  @override
  String get settings_subtitle_character_days =>
      'Deixe seu personagem favorito acompanhar você todos os dias';

  @override
  String moment_notification_comment_on_character_post(
      Object authorName, Object commentText, Object senderNickname) {
    return '$senderNickname deixou um comentário para $authorName: “$commentText”';
  }

  @override
  String get inbox_content_text_message_customer_service_message_send =>
      'Mensagens enviadas ao suporte';

  @override
  String get character_edit_relationship_none_label => 'Nenhum';

  @override
  String get auth_cancel_account_deletion_failed =>
      'Falha ao cancelar a exclusão da conta. Tente novamente mais tarde.';

  @override
  String get auth_delete_account_failed => 'Falha ao excluir a conta';

  @override
  String get auth_request_account_deletion_failed =>
      'Falha ao solicitar a exclusão da conta. Tente novamente mais tarde.';

  @override
  String get theme_font_shiguang_serif => 'Shiguang Serif';

  @override
  String get theme_font_clean_sans => 'Sans Limpa';

  @override
  String get theme_font_system => 'Fonte do sistema';

  @override
  String get theme_font_shiguang_serif_description =>
      'Suave e literária, ideal para leitura imersiva';

  @override
  String get theme_font_clean_sans_description =>
      'Clara e nítida, confortável para longas sessões de leitura';

  @override
  String get theme_font_system_description =>
      'Seguir a fonte padrão do sistema do dispositivo';

  @override
  String get font_selection_serif_name => 'Noto Serif TC';

  @override
  String get font_selection_sans_name => 'Noto Sans TC';

  @override
  String get font_selection_system_name => 'Fonte do sistema';

  @override
  String get font_selection_serif_description =>
      'Fonte com serifa elegante para uma leitura envolvente.';

  @override
  String get font_selection_sans_description =>
      'Fonte sem serifa clara e suave.';

  @override
  String get font_selection_system_description =>
      'Usar a fonte padrão do dispositivo.';

  @override
  String get font_selection_preview_sentence =>
      'Escreva mais um capítulo da sua história com quem você ama.';

  @override
  String get avatar_frame_error_generic => 'Erro';

  @override
  String get avatar_frame_sign_in_required => 'Inicie sessão primeiro';

  @override
  String get avatar_frame_default_name => 'Moldura de avatar do evento';

  @override
  String get background_exclusive_photos_tab => 'Fotos exclusivas';

  @override
  String get background_world_sign_in_chat =>
      'Entre na sua conta e acesse um chat de mundo';

  @override
  String get background_world_photo_load_error => 'Erro';

  @override
  String get background_world_no_photos => 'Nenhuma foto de mundo disponível';

  @override
  String get background_world_cover => 'Capa do mundo';

  @override
  String get background_world_cover_confirm =>
      'Definir a capa do mundo como fundo desta conversa?';

  @override
  String get background_world_default_limited => 'Plano de fundo limitado';

  @override
  String get background_world_default_character => 'Personagem';

  @override
  String get background_world_no_character_photos =>
      'Nenhuma foto de personagem disponível';

  @override
  String background_world_unlock_required(int count) {
    return 'É preciso ter $count pontos de afinidade para desbloquear';
  }

  @override
  String background_world_character_confirm(String name) {
    return 'Definir a foto de $name como fundo do chat do mundo?';
  }

  @override
  String background_world_affection_count(int count) {
    return '$count de afinidade';
  }

  @override
  String get reply_selection => 'Opções de resposta';

  @override
  String get chat_home_character_tab => 'Conversas com personagens';

  @override
  String get chat_home_world_tab => 'Mundos abertos';

  @override
  String get chat_home_world_error_generic => 'Erro';

  @override
  String get chat_home_world_pinned => 'Conversa do mundo fixada';

  @override
  String get chat_home_world_deleted =>
      'Conversa do mundo e histórico excluídos';

  @override
  String get chat_home_world_action_done => 'Concluído';

  @override
  String get chat_home_world_rename_title => 'Dê um nome a esta lembrança';

  @override
  String chat_home_world_delete_confirm(String name) {
    return 'Excluir o histórico de conversa de “$name”?\n\nConversas, resumos, relacionamentos e anotações serão excluídos permanentemente. Não é possível desfazer. O mundo publicado pelo criador será mantido.';
  }

  @override
  String get chat_home_world_empty_title =>
      'Ainda não há conversas de Mundos Abertos';

  @override
  String get chat_home_world_empty_desc =>
      'Comece a jogar em um Mundo Aberto para ver as conversas aqui.';

  @override
  String get chat_home_world_unnamed => 'Mundo sem nome';

  @override
  String get chat_home_world_private_test => 'Teste privado';

  @override
  String get chat_home_world_no_messages => 'Ainda não há mensagens';

  @override
  String get expand_features => 'Mostrar mais funcionalidades';

  @override
  String get chat_sticker_all => 'Todos';

  @override
  String get chat_mode_short_daily => 'Diário';

  @override
  String get chat_mode_short_story => 'História';

  @override
  String get chat_mode_short_immersive => 'Imersivo';

  @override
  String get chat_mode_short_resonance => 'Ressonância';

  @override
  String get chat_mode_short_gemini => 'Conversa';

  @override
  String get chat_theater_tool => 'Teatro';

  @override
  String chat_regenerate_insufficient_flowers(int cost) {
    return 'Flores insuficientes. Regenerar requer $cost Flores.';
  }

  @override
  String get chat_regenerate_paid_title => 'Regeneração paga';

  @override
  String chat_regenerate_paid_confirm(int cost) {
    return 'Você esgotou as regenerações gratuitas de hoje. No modo atual, isso custará $cost Flores. Continuar?';
  }

  @override
  String get chat_generic_error => 'Erro';

  @override
  String get chat_regenerate_confirm => 'Confirmar';

  @override
  String get comment_add_photo => 'Adicionar foto';

  @override
  String get comment_error_generic => 'Erro';

  @override
  String creator_profile_report_reason_prompt(String creatorName) {
    return 'Selecione o motivo para denunciar “$creatorName”:';
  }

  @override
  String get creator_profile_open_worlds => 'Mundos Abertos';

  @override
  String get creator_profile_generic_error => 'Erro';

  @override
  String get creator_profile_refresh => 'Atualizar';

  @override
  String get creator_profile_no_open_worlds =>
      'Este criador ainda não publicou nenhum mundo aberto.';

  @override
  String get creator_profile_unnamed_world => 'Mundo sem nome';

  @override
  String get creator_program_required_fields =>
      'Preencha sua área de criação e o motivo da inscrição.';

  @override
  String get creator_program_submitted =>
      'Inscrição enviada. A análise leva cerca de 1 a 3 dias.';

  @override
  String get creator_program_error => 'Erro';

  @override
  String get creator_program_login_required =>
      'Entre na sua conta antes de se inscrever no Programa de Criadores.';

  @override
  String get creator_program_title => 'Programa de Criadores';

  @override
  String get creator_program_headline =>
      'Mostre suas criações para mais pessoas';

  @override
  String get creator_program_intro =>
      'Se você tem criações públicas, pode participar do Programa de Criadores de 《戀戀拾光》. A análise leva de 1 a 3 dias.';

  @override
  String get creator_program_benefits_title => 'Benefícios do programa';

  @override
  String get creator_program_benefit_dashboard =>
      'Painel do criador: veja seguidores, personagens públicos, curtidas e novos seguidores do mês.';

  @override
  String get creator_program_benefit_fans =>
      'Relacionamento com fãs: envie cartas, gerencie fãs e ofereça recompensas com suas flores.';

  @override
  String get creator_program_benefit_exposure =>
      'Divulgação oficial: novos personagens podem aparecer no Instagram e nas recomendações do jogo.';

  @override
  String get creator_program_benefit_monthly =>
      'Recompensa mensal: publique pelo menos 3 personagens novos no mês e receba 520 flores no mês seguinte.';

  @override
  String get creator_program_benefit_merch =>
      'Colaboração em produtos: se seus personagens participarem de produtos ou caixas de presente oficiais, você poderá receber remuneração conforme o projeto.';

  @override
  String creator_program_last_review_note(String reason) {
    return 'Observações da análise anterior: $reason';
  }

  @override
  String get creator_program_apply_heading => 'Inscrever-se';

  @override
  String get creator_program_direction_label => 'Área de criação';

  @override
  String get creator_program_direction_hint =>
      'Ex.: romance moderno, histórico, fantasia, BL, GL…';

  @override
  String get creator_program_reason_label => 'Por que deseja participar?';

  @override
  String get creator_program_reason_hint =>
      'Conte como pretende desenvolver seus personagens e interagir com os fãs.';

  @override
  String get creator_program_social_label => 'Link de rede social (opcional)';

  @override
  String get creator_program_social_hint =>
      'Instagram, Threads, site pessoal etc.';

  @override
  String get creator_program_submit => 'Enviar inscrição';

  @override
  String get creator_program_public_character_note =>
      'Antes de enviar, o sistema verificará se sua conta tem pelo menos 1 personagem público.';

  @override
  String get creator_program_status_pending => 'Inscrição em análise';

  @override
  String get creator_program_status_pending_desc =>
      'Recebemos sua inscrição. A análise leva de 1 a 3 dias. Avisaremos pela caixa de mensagens do jogo.';

  @override
  String get creator_program_status_approved => 'Status de criador aprovado 🎉';

  @override
  String get creator_program_status_approved_desc =>
      'Parabéns por entrar no Programa de Criadores de 《戀戀拾光》! O painel, a gestão de fãs e os banners serão vinculados a esse status em atualizações futuras.';

  @override
  String get creator_program_status_suspended => 'Status de criador suspenso';

  @override
  String get creator_program_status_suspended_desc =>
      'Os recursos exclusivos para criadores estão temporariamente indisponíveis. Confira o aviso oficial na caixa de mensagens do jogo.';

  @override
  String get creator_program_status_revoked => 'Status de criador revogado';

  @override
  String get creator_program_status_revoked_desc =>
      'Os recursos exclusivos para criadores estão indisponíveis. Em caso de dúvidas, entre em contato com o suporte.';

  @override
  String get creator_program_status_title => 'Status de criador';

  @override
  String creator_program_current_status(String status) {
    return 'Status atual: $status';
  }

  @override
  String creator_program_official_note(String reason) {
    return 'Observação oficial: $reason';
  }

  @override
  String get creator_dashboard_error1 => 'Erro';

  @override
  String get creator_dashboard_access_title1 => 'Painel de criadores';

  @override
  String get creator_dashboard_status_notice_title1 =>
      'Creator Dashboard Access Notice';

  @override
  String get creator_dashboard_apply_title1 => 'Solicitar acesso ao painel';

  @override
  String get creator_dashboard_access_subtitle1 =>
      'Estatísticas de personagens · Novos seguidores e perdas · Gestão de seguidores';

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
  String get creator_dashboard_my_characters1 => 'Minhas personagens';

  @override
  String get creator_dashboard_my_worlds1 => 'Meus mundos abertos';

  @override
  String get creator_dashboard_create_world1 => 'Criar mundo aberto';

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
  String get creator_dashboard_world_drafts1 => 'Rascunhos de mundos';

  @override
  String get creator_dashboard_world_drafts_hint1 => 'Worlds not yet finished';

  @override
  String get creator_dashboard_no_drafts1 => 'No drafts yet';

  @override
  String get creator_dashboard_no_worlds1 => 'No worlds yet';

  @override
  String get creator_dashboard_unnamed_world1 => 'Mundo sem título';

  @override
  String get creator_dashboard_delete_world_draft1 => 'Delete world draft';

  @override
  String get creator_dashboard_private_test1 => 'Teste privado';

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
  String get creator_dashboard_confirm_send1 => 'Confirmar envio';

  @override
  String get creator_dashboard_form_heading1 =>
      'Apply for the Lianlian Shiguang Creator Dashboard';

  @override
  String get creator_dashboard_form_description1 =>
      'Tell us about your creative direction and how you plan to use character analytics and follower management. This is not a partnership contract.';

  @override
  String get creator_dashboard_direction_label1 => 'Direção criativa';

  @override
  String get creator_dashboard_direction_hint1 =>
      'Ex.: romance moderno, histórico, fantasia, BL, GL…';

  @override
  String get creator_dashboard_reason_label1 => 'Motivo do pedido de acesso';

  @override
  String get creator_dashboard_reason_hint1 =>
      'Share your experience and which dashboard features you need';

  @override
  String get creator_dashboard_sending1 => 'A enviar…';

  @override
  String get creator_dashboard_submit1 => 'Solicitar acesso ao painel';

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
  String get creator_support_page_title1 => 'Central de suporte';

  @override
  String get creator_support_new_report1 => 'Nova solicitação';

  @override
  String get creator_support_error1 => 'Erro';

  @override
  String get creator_support_no_cases1 => 'Ainda não há solicitações';

  @override
  String get creator_support_unread1 => 'Não lida';

  @override
  String get creator_support_load_more1 => 'Carregar mais';

  @override
  String get creator_support_category_label1 => 'Categoria do problema';

  @override
  String get creator_support_character_optional1 =>
      'Personagem relacionado (opcional)';

  @override
  String get creator_support_no_character1 => 'Nenhum personagem';

  @override
  String get creator_support_report_title1 => 'Título da solicitação';

  @override
  String get creator_support_report_description1 => 'Descrição do problema';

  @override
  String creator_support_select_images1(int count) {
    return 'Selecionar capturas ($count/3, menos de 2 MB cada)';
  }

  @override
  String get creator_support_images_private1 =>
      'Apenas o criador e a equipe oficial podem ver as capturas.';

  @override
  String get creator_support_submitting1 => 'Enviando…';

  @override
  String get creator_support_submit1 => 'Confirmar envio';

  @override
  String get creator_support_image_too_large1 =>
      'A imagem excede 2 MB. Escolha outra.';

  @override
  String get creator_support_fill_title_description1 =>
      'Preencha o título e a descrição.';

  @override
  String get creator_support_case_sent1 => 'Solicitação enviada';

  @override
  String creator_support_case_sent_partial1(int count) {
    return 'Solicitação enviada, mas $count capturas não foram carregadas';
  }

  @override
  String get creator_support_detail_title1 => 'Detalhes da solicitação';

  @override
  String get creator_support_image_max1 =>
      'Cada captura deve ter menos de 2 MB';

  @override
  String get creator_support_jpg_png_only1 => 'Apenas JPG / PNG';

  @override
  String get creator_support_reply_sent1 => 'Resposta enviada';

  @override
  String creator_support_reply_sent_partial1(int count) {
    return 'Texto enviado, mas $count imagens não foram carregadas';
  }

  @override
  String get creator_support_empty_content1 =>
      'O conteúdo não pode ficar vazio';

  @override
  String get creator_support_recall_message1 => 'Recolher mensagem';

  @override
  String get creator_support_delete_message1 => 'Excluir mensagem';

  @override
  String get creator_support_recall_warning1 =>
      'Ambas as partes verão “Esta mensagem foi recolhida”; os anexos ficarão indisponíveis.';

  @override
  String get creator_support_delete_warning1 =>
      'Ocultar apenas na sua tela; a outra pessoa manterá a mensagem.';

  @override
  String get creator_support_cancel1 => 'Cancelar';

  @override
  String get creator_support_confirm1 => 'Confirmar';

  @override
  String get creator_support_operation_success1 => 'Operação concluída';

  @override
  String get creator_support_edit_message1 => 'Editar mensagem';

  @override
  String creator_support_recall_remaining1(int seconds) {
    return 'Recolher mensagem ($seconds s restantes)';
  }

  @override
  String get creator_support_recall_expired1 =>
      'Recolher mensagem (mais de 60 s)';

  @override
  String get creator_support_case_updated1 => 'Solicitação atualizada';

  @override
  String get creator_support_loading1 => 'Carregando…';

  @override
  String creator_support_creator_uid1(String uid) {
    return 'UID do criador: $uid';
  }

  @override
  String get creator_support_internal_note1 =>
      'Notas internas (ocultas do criador)';

  @override
  String get creator_support_save_internal_note1 => 'Salvar notas internas';

  @override
  String get creator_support_case_images1 => 'Capturas da solicitação';

  @override
  String get creator_support_official1 => 'Equipe oficial de Lianlian Shiguang';

  @override
  String get creator_support_creator1 => 'Criador';

  @override
  String get creator_support_recalled1 => 'Esta mensagem foi recolhida';

  @override
  String get creator_support_edited1 => 'Editado';

  @override
  String get creator_support_reply_hint1 => 'Digite uma resposta…';

  @override
  String get creator_support_attach_image1 => 'Anexar capturas (até 3)';

  @override
  String get creator_support_send1 => 'Enviar';

  @override
  String get creator_support_admin_title1 =>
      'Gerenciamento de solicitações de criadores';

  @override
  String get creator_support_new_reply1 => 'Nova resposta';

  @override
  String get creator_support_load_more_cases1 => 'Carregar mais solicitações';

  @override
  String get creator_support_image_load_error1 => 'Falha ao carregar captura';

  @override
  String get creator_support_edit_hint1 => 'Editar conteúdo da mensagem';

  @override
  String get creator_support_save1 => 'Salvar';

  @override
  String get creator_support_status_pending1 => 'Pendente';

  @override
  String get creator_support_status_progress1 => 'Em andamento';

  @override
  String get creator_support_status_waiting1 => 'Aguardando informações';

  @override
  String get creator_support_status_resolved1 => 'Resolvido';

  @override
  String get creator_support_cat_character1 => 'Gestão de personagens';

  @override
  String get creator_support_cat_ai1 => 'Problema com interação de IA';

  @override
  String get creator_support_cat_dashboard1 => 'Painel do criador';

  @override
  String get creator_support_cat_cooperation1 => 'Colaborações e benefícios';

  @override
  String get creator_support_cat_other1 => 'Outros problemas';

  @override
  String get desktop_widget_size_small1 => 'Pequeno';

  @override
  String get desktop_widget_size_medium1 => 'Médio';

  @override
  String get desktop_widget_size_large1 => 'Grande';

  @override
  String get desktop_widget_cancel1 => 'Cancelar';

  @override
  String get desktop_widget_delete1 => 'Excluir';

  @override
  String desktop_widget_days_remaining1(int days) {
    return 'Faltam $days dias';
  }

  @override
  String get desktop_widget_days_today1 => 'É hoje';

  @override
  String desktop_widget_days_elapsed1(int days) {
    return 'Há $days dias';
  }

  @override
  String get desktop_widget_daily_quote1 => 'Frase do dia';

  @override
  String get desktop_widget_update_daily1 => 'Atualizar uma vez por dia';

  @override
  String get desktop_widget_character_birthday1 => 'Aniversário do personagem';

  @override
  String get desktop_widget_change1 => 'Alterar';

  @override
  String get desktop_widget_mood1 => 'Humor';

  @override
  String get desktop_widget_current_state1 => 'Estado atual';

  @override
  String get desktop_widget_location1 => 'Localização';

  @override
  String get desktop_widget_relationship1 => 'Relação';

  @override
  String get desktop_widget_outfit1 => 'Roupa';

  @override
  String get desktop_widget_weather1 => 'Clima';

  @override
  String get desktop_widget_thought1 => 'Pensamentos';

  @override
  String get desktop_widget_action1 => 'Ações';

  @override
  String get desktop_widget_affinity1 => 'Afinidade';

  @override
  String get desktop_widget_character_status1 => 'Estado do personagem';

  @override
  String get desktop_widget_no_posts1 =>
      'Ainda não há publicações do personagem';

  @override
  String get desktop_widget_crop_position1 => 'Ajustar posição do personagem';

  @override
  String get desktop_widget_crop_action1 => 'Amplie / arraste para ajustar';

  @override
  String get desktop_widget_crop_hint1 =>
      'Use dois dedos para ampliar e um para arrastar sem mover a página.';

  @override
  String get desktop_widget_crop_title1 =>
      'Ajustar enquadramento do personagem';

  @override
  String get desktop_widget_reset1 => 'Redefinir';

  @override
  String get desktop_widget_crop_instructions1 =>
      'Arraste com um dedo para posicionar e use dois para redimensionar. O quadro mostra a área visível no widget.';

  @override
  String desktop_widget_crop_position_scale1(int x, int y, String scale) {
    return 'Posição: $x% / $y% · Zoom: $scale×';
  }

  @override
  String get desktop_widget_apply1 => 'Aplicar';

  @override
  String get desktop_widget_just_posted1 => 'Acabou de publicar';

  @override
  String get desktop_widget_important_day1 => 'Dia especial';

  @override
  String get desktop_widget_no_date1 => 'Nenhuma data selecionada';

  @override
  String get desktop_widget_first_met1 => 'O dia em que nos conhecemos';

  @override
  String get desktop_widget_error1 => 'Erro';

  @override
  String get event_memory_select_character_title1 => 'Selecionar personagem';

  @override
  String get event_memory_my_characters1 => 'Meus personagens';

  @override
  String get event_memory_friend_characters1 => 'Personagens amigos';

  @override
  String get event_memory_friend_badge1 => 'Amigo';

  @override
  String get event_memory_unnamed_character1 => 'Personagem sem nome';

  @override
  String get event_memory_generic_error1 => 'Erro';

  @override
  String get memory_collection_title1 => 'Coleção de Memórias';

  @override
  String get memory_collection_avatar_frames1 => 'Molduras de Avatar';

  @override
  String get memory_collection_stickers1 => 'Adesivos';

  @override
  String get memory_collection_memories1 => 'Memórias';

  @override
  String get memory_collection_try_again1 => 'Tente novamente mais tarde.';

  @override
  String get memory_collection_error1 => 'Erro';

  @override
  String get memory_collection_chat_background1 => 'Fundos de Conversa';

  @override
  String get memory_collection_got_it1 => 'Entendi';

  @override
  String get memory_collection_not_now1 => 'Agora não';

  @override
  String get memory_collection_confirm_delete1 => 'Confirmar exclusão';

  @override
  String get memory_collection_close1 => 'Fechar';

  @override
  String get memory_collection_delete1 => 'Excluir';

  @override
  String get memory_collection_image_preparing1 => 'Preparando imagem';

  @override
  String get memory_collection_remove_favorite1 => 'Remover da coleção';

  @override
  String get memory_collection_removed1 => 'Removido da coleção';

  @override
  String get event_memory_performance_opening1 =>
      'Alguns momentos permanecem,\nmesmo depois do fim da história.';

  @override
  String get event_memory_performance_generic_error1 => 'Erro';

  @override
  String get event_memory_performance_collected1 => 'Guardado';

  @override
  String get event_memory_performance_saving1 => 'A guardar…';

  @override
  String get event_memory_performance_save_gallery1 => 'Guardar na galeria';

  @override
  String get event_memory_performance_done1 => 'Concluído';

  @override
  String get event_memory_performance_uncollect_title1 => 'Remover da coleção?';

  @override
  String get event_memory_performance_not_now1 => 'Agora não';

  @override
  String get event_memory_performance_uncollect1 => 'Remover da coleção';

  @override
  String get event_memory_performance_uncollected1 => 'Removido da coleção';

  @override
  String get event_memory_performance_login_to_collect1 =>
      'Inicie sessão para guardar esta memória';

  @override
  String get event_memory_performance_web_gallery_unsupported1 =>
      'A versão Web não permite guardar diretamente na galeria do telemóvel';

  @override
  String get event_memory_performance_gallery_permission1 =>
      'É necessária permissão para aceder às fotografias';

  @override
  String get event_memory_performance_image_not_ready1 =>
      'A imagem ainda não está pronta. Tente novamente';

  @override
  String get event_memory_performance_gallery_saved1 => 'Guardado na galeria';

  @override
  String get event_memory_performance_skip1 => 'Saltar';

  @override
  String get event_memory_performance_memory_label1 => 'Memória';

  @override
  String get event_memory_performance_tap_continue1 => 'Toque para continuar';

  @override
  String get event_memory_performance_tap_show_full1 =>
      'Toque para mostrar todo o texto';

  @override
  String get event_memory_performance_brand_limited_memory1 =>
      'Lianlian Shiguang · Memória limitada';

  @override
  String get event_ended1 => 'Evento encerrado';

  @override
  String get event_default_name1 => 'Evento por tempo limitado';

  @override
  String get event_default_subtitle1 =>
      'Crie lembranças especiais com ele nesta estação.';

  @override
  String get event_currency_default1 => 'Moeda do evento';

  @override
  String get event_tasks_today1 => 'Tarefas de hoje';

  @override
  String event_tasks_subtitle1(String currency) {
    return 'Conclua tarefas, junte $currency e desbloqueie conteúdo exclusivo.';
  }

  @override
  String get event_milestones_title1 => 'Progresso acumulado';

  @override
  String event_milestones_subtitle1(String currency) {
    return 'Acumule $currency para resgatar recompensas exclusivas.';
  }

  @override
  String get event_memory_title1 => 'Memórias exclusivas';

  @override
  String get event_memory_subtitle1 =>
      'Guarde uma lembrança exclusiva deste evento.';

  @override
  String get event_shop_title1 => 'Loja do evento';

  @override
  String event_shop_subtitle1(String currency) {
    return 'Troque $currency por recompensas exclusivas.';
  }

  @override
  String get event_info_title1 => 'Detalhes do evento';

  @override
  String get event_info_default1 =>
      'Conclua tarefas para ganhar moedas do evento.\nAs recompensas serão entregues conforme as regras.\nMoedas restantes serão tratadas conforme as regras após o evento.';

  @override
  String get event_generic_error1 => 'Erro';

  @override
  String get event_task_default1 => 'Tarefa do evento';

  @override
  String get event_claimed1 => 'Resgatado';

  @override
  String get event_claim1 => 'Resgatar';

  @override
  String get event_in_progress1 => 'Em andamento';

  @override
  String get event_reward_default1 => 'Recompensa exclusiva';

  @override
  String get event_product_default1 => 'Item do evento';

  @override
  String get event_cancel1 => 'Cancelar';

  @override
  String get event_confirm_exchange1 => 'Confirmar troca';

  @override
  String get event_limited_product1 => 'Item exclusivo';

  @override
  String event_insufficient_currency1(String currency) {
    return '$currency insuficiente';
  }

  @override
  String get event_close1 => 'Fechar';

  @override
  String event_redeemed_count_limit1(int count, int max) {
    return 'Resgatado $count / $max vezes';
  }

  @override
  String event_redeemed_count1(int count) {
    return 'Resgatado $count vezes';
  }

  @override
  String get event_redeemed1 => 'Resgatado';

  @override
  String get event_exchange1 => 'Trocar';

  @override
  String get login_account_deletion_started1 =>
      'Exclusão da conta em andamento';

  @override
  String get login_account_deletion_expired_description1 =>
      'O prazo de três dias para cancelar a exclusão terminou. Esta conta não pode mais ser restaurada. Entre em contato com o suporte se precisar de ajuda.';

  @override
  String get login_account_deletion_confirm1 => 'OK';

  @override
  String get event_memory_limited_title1 => 'Memória Exclusiva';

  @override
  String get moment_detail_add_photo1 => 'Adicionar foto';

  @override
  String get moment_detail_error1 => 'Erro';

  @override
  String get notification_claim_before_delete1 =>
      'Resgate as flores antes de excluir a mensagem de presente';

  @override
  String get notification_error1 => 'Erro';

  @override
  String get notification_creator_gift_already_claimed1 =>
      'Você já resgatou estas flores';

  @override
  String notification_creator_gift_claim_success1(Object amount) {
    return 'Você resgatou $amount flores!';
  }

  @override
  String get notification_creator_gift_title1 => 'Presente do criador';

  @override
  String notification_creator_gift_amount1(Object amount) {
    return '$amount flores';
  }

  @override
  String get notification_creator_gift_claimed1 => 'Resgatado';

  @override
  String get notification_creator_gift_claiming1 => 'Resgatando…';

  @override
  String get notification_creator_gift_claim_button1 => 'Resgatar flores';

  @override
  String get notification_support_subject1 => 'Título enviado pelo jogador';

  @override
  String get notification_support_content1 => 'Conteúdo enviado pelo jogador';

  @override
  String get notification_support_reported1 => 'Conteúdo denunciado';

  @override
  String get notification_support_reply1 => 'Resposta do suporte';

  @override
  String get notification_share_mail1 => 'Compartilhar mensagem';

  @override
  String get notification_original_question1 => 'Sua pergunta original';

  @override
  String get notification_preferences_chat_title1 =>
      'Conversas com personagens';

  @override
  String get notification_preferences_chat_subtitle1 =>
      'Notificações push de respostas dos personagens';

  @override
  String get notification_preferences_moments_title1 => 'Novas publicações';

  @override
  String get notification_preferences_moments_subtitle1 =>
      'Publicações de criadores e personagens que você segue';

  @override
  String get notification_preferences_social_title1 => 'Notificações sociais';

  @override
  String get notification_preferences_social_subtitle1 =>
      'Curtidas, comentários, seguidores e interações com personagens';

  @override
  String get notification_preferences_announcements_title1 =>
      'Anúncios oficiais';

  @override
  String get notification_preferences_announcements_subtitle1 =>
      'Notificações de anúncios oficiais gerais';

  @override
  String get notification_preferences_events_title1 => 'Lembretes de eventos';

  @override
  String get notification_preferences_events_subtitle1 =>
      'Avisos de eventos prestes a terminar';

  @override
  String get notification_preferences_save_failed1 =>
      'Não foi possível salvar as configurações de notificações. Tente novamente mais tarde.';

  @override
  String get notification_preferences_page_title1 =>
      'Preferências de notificações';

  @override
  String get notification_preferences_login_required1 =>
      'Entre na sua conta primeiro';

  @override
  String get notification_preferences_load_failed1 =>
      'Não foi possível carregar as preferências de notificações. Tente novamente mais tarde.';

  @override
  String get notification_preferences_footer1 =>
      'Essas configurações são sincronizadas em todos os dispositivos da mesma conta de jogador. As permissões de notificação do sistema devem ser configuradas separadamente em cada dispositivo. Desativar as notificações push não apaga a caixa de mensagens do jogo nem as notificações já recebidas.';

  @override
  String get official_studio_text_0011 =>
      'Guide completed, but the viewed status could not sync and may appear again.';

  @override
  String get official_studio_text_0021 => 'Entre primeiro';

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
  String get official_studio_text_0101 => 'Gestão de seguidores';

  @override
  String get official_studio_text_0111 => 'View and remove followers';

  @override
  String get official_studio_text_0121 => 'Análises do criador';

  @override
  String get official_studio_text_0131 =>
      'Character popularity and total play count';

  @override
  String get official_studio_text_0141 => 'Mensagens dos fãs';

  @override
  String get official_studio_text_0151 => 'Send messages to your followers';

  @override
  String get official_studio_text_0161 => 'Fan Benefits';

  @override
  String get official_studio_text_0171 => 'Gift your own flowers to followers';

  @override
  String get official_studio_text_0181 => 'Recompensa mensal do criador';

  @override
  String get official_studio_text_0191 =>
      'Publish 3 new characters to claim 300 flowers';

  @override
  String get official_studio_text_0201 => 'Banner do criador';

  @override
  String get official_studio_text_0211 => 'Set your public creator-page banner';

  @override
  String get official_studio_text_0221 => 'Informações da parceria';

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
  String get official_studio_text_1141 => 'Ir à loja';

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
  String get official_studio_text_1731 => 'Pular';

  @override
  String get official_studio_text_1741 => 'Anterior';

  @override
  String get official_studio_text_1751 => 'Concluído';

  @override
  String get official_studio_text_1761 => 'Seguinte';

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
      'Escolha seus tipos de personagem favoritos';

  @override
  String get preference_selection_description1 =>
      'Selecione de 3 a 5 tags de que você gosta para receber recomendações mais adequadas.';

  @override
  String get preference_selection_recommendation_note1 =>
      'Essas preferências servem apenas para melhorar as recomendações. Você ainda poderá explorar outros tipos de personagem.';

  @override
  String get preference_selection_selected1 => 'Selecionadas';

  @override
  String get preference_selection_start1 => 'Começar a explorar';

  @override
  String preference_selection_max_error1(int count) {
    return 'Você pode selecionar até $count tags.';
  }

  @override
  String get preference_selection_save_failed1 =>
      'Não foi possível salvar suas preferências. Tente novamente mais tarde.';

  @override
  String get preference_group_personality1 => 'Personalidade';

  @override
  String get preference_group_relationship_age1 =>
      'Relacionamento e diferença de idade';

  @override
  String get preference_group_story1 => 'Ambientação';

  @override
  String get preference_tag_gentle1 => 'Gentil';

  @override
  String get preference_tag_cold1 => 'Frio e distante';

  @override
  String get preference_tag_scheming1 => 'Ardiloso';

  @override
  String get preference_tag_tsundere1 => 'Tsundere';

  @override
  String get preference_tag_loyal1 => 'Leal';

  @override
  String get preference_tag_yandere1 => 'Yandere';

  @override
  String get preference_tag_mysterious1 => 'Misterioso';

  @override
  String get preference_tag_healing1 => 'Acolhedor';

  @override
  String get preference_tag_gap_moe1 => 'Contraste inesperado';

  @override
  String get preference_tag_older1 => 'Mais velho';

  @override
  String get preference_tag_younger1 => 'Mais novo';

  @override
  String get preference_tag_ceo1 => 'CEO dominador';

  @override
  String get preference_tag_school1 => 'Escola';

  @override
  String get preference_tag_workplace1 => 'Trabalho';

  @override
  String get preference_tag_ancient1 => 'Época histórica';

  @override
  String get preference_tag_nonhuman1 => 'Não humano';

  @override
  String get private_label1 => 'Privado';

  @override
  String get profile_page_world_tab1 => 'Mundos Abertos';

  @override
  String get profile_page_login_required1 => 'Entre na sua conta primeiro';

  @override
  String get profile_page_world_load_failed1 =>
      'Não foi possível carregar os mundos. Tente novamente mais tarde.';

  @override
  String get profile_page_my_worlds1 => 'Meus Mundos Abertos';

  @override
  String get profile_page_create_world1 => 'Criar Mundo';

  @override
  String get profile_page_worlds_empty1 => 'Nenhum mundo criado ainda';

  @override
  String get profile_page_worlds_empty_hint1 => 'Crie seu primeiro mundo';

  @override
  String get profile_page_world_untitled1 => 'Mundo sem nome';

  @override
  String get profile_page_world_public1 => 'Público';

  @override
  String get profile_page_world_private1 => 'Privado';

  @override
  String profile_page_world_character_count1(int count) {
    return '$count personagens';
  }

  @override
  String get profile_page_world_enter_chat1 => 'Entrar no chat';

  @override
  String get profile_page_world_edit1 => 'Editar';

  @override
  String get profile_page_create_character1 => 'Criar personagem';

  @override
  String get profile_page_event_frame_default1 => 'Moldura de avatar do evento';

  @override
  String get public_worlds_explore_title1 => 'Explorar mundos públicos';

  @override
  String get public_worlds_search_tooltip1 => 'Pesquisar mundos abertos';

  @override
  String get public_worlds_load_failed1 =>
      'Os mundos públicos estão temporariamente indisponíveis';

  @override
  String get public_worlds_refresh1 => 'Atualizar';

  @override
  String get public_worlds_empty1 =>
      'Os mundos públicos estão sendo preparados. Aguarde!';

  @override
  String get public_worlds_unnamed1 => 'Mundo sem nome';

  @override
  String get world_explore_subtitle1 =>
      'Entre em mundos diferentes e descubra jornadas únicas';

  @override
  String get settings_notification_preferences_title1 =>
      'Preferências de notificações';

  @override
  String get settings_notification_preferences_subtitle1 =>
      'Escolha quais notificações deseja receber e sincronize entre dispositivos';

  @override
  String get settings_admin_section1 => 'Administração';

  @override
  String get settings_admin_dashboard1 => 'Painel administrativo';

  @override
  String get settings_admin_tools_subtitle1 => 'Ferramentas internas de gestão';

  @override
  String get world_chat_back1 => 'Voltar';

  @override
  String get world_chat_mode_tooltip1 =>
      'Modo de resposta (IA e desconto de flores ainda não conectados)';

  @override
  String get world_chat_menu1 => 'Menu do mundo';

  @override
  String get world_chat_mode_story1 => 'História';

  @override
  String get world_chat_mode_immersive1 => 'Imersão';

  @override
  String get world_chat_mode_resonance1 => 'Ressonância';

  @override
  String get world_chat_mode_interaction1 => 'Interação';

  @override
  String world_chat_mode_cost1(String mode, int cost) {
    return '$mode · $cost flores';
  }

  @override
  String world_memo_read_failed1(String error) {
    return 'Não foi possível carregar os lembretes: $error';
  }

  @override
  String get world_memo_sync_failed1 =>
      'A sincronização falhou temporariamente. Exibindo os lembretes carregados anteriormente.';

  @override
  String get world_memo_server_no_id1 =>
      'O servidor não retornou um ID de lembrete';

  @override
  String world_memo_save_failed1(String error) {
    return 'Falha ao salvar: $error';
  }

  @override
  String get world_memo_delete_title1 => 'Excluir lembrete?';

  @override
  String get world_memo_delete_warning1 => 'Esta ação não pode ser desfeita.';

  @override
  String get world_memo_cancel1 => 'Cancelar';

  @override
  String get world_memo_delete1 => 'Excluir';

  @override
  String world_memo_cancel_reminder_failed1(String error) {
    return 'Lembrete excluído, mas não foi possível cancelar o aviso no dispositivo antigo: $error';
  }

  @override
  String world_memo_delete_failed1(String error) {
    return 'Falha ao excluir: $error';
  }

  @override
  String get world_memo_title1 => 'Lembretes';

  @override
  String world_memo_world_personal1(String worldName) {
    return '$worldName | Lembretes pessoais';
  }

  @override
  String get world_memo_sync_notice1 =>
      'Os horários dos avisos são sincronizados entre dispositivos. Notificações push são enviadas aos dispositivos conectados com permissão de notificações.';

  @override
  String get world_memo_loading1 => 'Carregando…';

  @override
  String get world_memo_empty1 =>
      'Ainda não há lembretes. Toque em + para adicionar.';

  @override
  String world_memo_reminder_date1(String date) {
    return 'Aviso: $date';
  }

  @override
  String get world_memo_reminder_future1 =>
      'O horário do aviso deve ser no futuro';

  @override
  String get world_memo_content_required1 => 'Digite o conteúdo primeiro';

  @override
  String get world_memo_edit_title1 => 'Editar lembrete';

  @override
  String get world_memo_add_title1 => 'Novo lembrete';

  @override
  String get world_memo_content_label1 => 'Conteúdo do lembrete';

  @override
  String get world_memo_content_hint1 => 'Escreva algo que queira lembrar…';

  @override
  String get world_memo_reminder_settings1 => 'Configurações de aviso';

  @override
  String get world_memo_no_reminder1 => 'Nenhum aviso definido';

  @override
  String get world_memo_reminder_choose1 =>
      'Escolha data e hora para um aviso sincronizado';

  @override
  String get world_memo_clear_reminder1 => 'Limpar data do aviso';

  @override
  String get world_memo_save1 => 'Salvar lembrete';

  @override
  String get world_chat_open_world1 => 'Mundo aberto';

  @override
  String get world_chat_flower_sync1 =>
      'Não foi possível sincronizar o saldo de flores';

  @override
  String get world_chat_web_store_unavailable1 =>
      'A compra de flores não está disponível na web';

  @override
  String get world_chat_sync_unavailable1 =>
      'A sincronização em tempo real está indisponível. Reabra o chat para carregar o histórico.';

  @override
  String get world_chat_stopped1 =>
      'Geração interrompida. Nenhuma flor será cobrada.';

  @override
  String get world_chat_cannot_stop1 =>
      'A resposta pode já ter terminado. Confira o chat e suas flores.';

  @override
  String get world_chat_stop_retry1 =>
      'Não foi possível parar. Tente novamente.';

  @override
  String get world_chat_connection_failed1 => 'Falha na conexão';

  @override
  String get world_chat_network_failed1 => 'Rede temporariamente indisponível';

  @override
  String get world_chat_no_regenerate1 => 'Não há resposta para regenerar';

  @override
  String get world_chat_paid_regenerate1 => 'Regeneração paga';

  @override
  String get world_chat_cancel1 => 'Cancelar';

  @override
  String get world_chat_confirm1 => 'Confirmar';

  @override
  String get world_chat_no_continue1 => 'Não há história para continuar';

  @override
  String get world_chat_no_save1 => 'Ainda não há conversas para salvar';

  @override
  String get world_chat_loading1 => 'O chat ainda está carregando';

  @override
  String get world_chat_unnamed_character1 => 'Personagem sem nome';

  @override
  String get world_chat_bg_wait1 =>
      'Você poderá alterar o fundo após carregar o chat';

  @override
  String get world_chat_sign_in1 => 'Faça login primeiro';

  @override
  String get world_chat_choose_mode1 => 'Escolher modo do mundo';

  @override
  String get world_chat_mode_charge_expl1 =>
      'As flores são cobradas por resposta bem-sucedida conforme o modo; falhas são gratuitas.';

  @override
  String get world_chat_photo_selected1 => 'Foto selecionada';

  @override
  String get world_chat_got_it1 => 'Entendi';

  @override
  String get world_chat_status_settings1 => 'Configurações de status do mundo';

  @override
  String get world_chat_save_settings1 => 'Salvar configurações';

  @override
  String get world_chat_status_saved1 =>
      'Preferências de status salvas para este mundo';

  @override
  String get world_chat_not_ready1 => 'O chat do mundo ainda não está pronto';

  @override
  String get world_chat_enter_first1 => 'Entre primeiro no chat do mundo';

  @override
  String get world_chat_photo1 => 'Foto';

  @override
  String get world_chat_profile1 => 'Perfil';

  @override
  String get world_chat_interaction1 => 'Interações';

  @override
  String get world_chat_theater1 => 'Teatro';

  @override
  String get world_chat_status1 => 'Status';

  @override
  String get world_chat_secret1 => 'Capítulos secretos';

  @override
  String get world_chat_mood1 => 'Humor';

  @override
  String get world_chat_outfit1 => 'Roupa';

  @override
  String get world_chat_relationship1 => 'Relacionamento';

  @override
  String get world_chat_thought1 => 'Pensamentos';

  @override
  String get world_chat_weather1 => 'Clima';

  @override
  String get world_chat_current_state1 => 'Estado atual';

  @override
  String get world_chat_action1 => 'Ação';

  @override
  String get world_chat_affinity1 => 'Afinidade';

  @override
  String get world_chat_generating1 => 'O mundo se desenrola em silêncio…';

  @override
  String get world_chat_screenshot1 => 'Compartilhar captura';

  @override
  String get world_chat_copy1 => 'Copiar conteúdo';

  @override
  String get world_chat_copied1 => 'Copiado';

  @override
  String get world_chat_edit1 => 'Editar';

  @override
  String get world_chat_delete1 => 'Excluir';

  @override
  String get world_chat_report1 => 'Denunciar conversa';

  @override
  String get world_chat_feedback1 => 'Enviar sugestão';

  @override
  String get world_chat_edit_segment1 => 'Editar trecho da personagem';

  @override
  String get world_chat_save1 => 'Salvar';

  @override
  String get world_chat_updated1 => 'Mensagem atualizada';

  @override
  String get world_chat_delete_segment1 => 'Excluir trecho';

  @override
  String get world_chat_deleted_segment1 => 'Trecho excluído';

  @override
  String get world_chat_edit_message1 => 'Editar mensagem';

  @override
  String get world_chat_edit_hint1 => 'Edite seu texto';

  @override
  String get world_chat_delete_conversation1 => 'Excluir conversa';

  @override
  String get world_chat_no_chat1 => 'Ainda não há conversas';

  @override
  String get world_chat_cancel_select1 => 'Cancelar seleção';

  @override
  String get world_chat_input_hint1 => 'Escreva sua história…';

  @override
  String get world_chat_screenshot_done1 => 'Seu momento especial está pronto';

  @override
  String get world_chat_screenshot_style1 => 'Alterar cores da captura';

  @override
  String get world_chat_reselect1 => 'Selecionar novamente';

  @override
  String get world_chat_download_share1 => 'Baixar e compartilhar';

  @override
  String get world_records_summary_title1 => 'Resumo da história';

  @override
  String world_records_loaded_count1(int count) {
    return '$count mensagens carregadas, organizadas na ordem da história.';
  }

  @override
  String get world_records_auto_summary_pending1 =>
      'A revisão inclui apenas as conversas carregadas; o resumo automático por IA ainda não está disponível.';

  @override
  String get world_records_empty_story1 => 'Ainda não há história para rever';

  @override
  String get world_records_narrator_name1 => 'Narrador do mundo';

  @override
  String get world_records_relationships_title1 => 'Relações entre personagens';

  @override
  String get world_records_affinity_note1 =>
      'A afinidade é calculada separadamente para cada personagem oficial; NPCs temporários não recebem pontos.';

  @override
  String get world_records_empty_characters1 =>
      'Ainda não há dados de personagens oficiais';

  @override
  String world_records_affinity_score_with_next1(int score, int next) {
    return 'Afinidade $score / $next';
  }

  @override
  String world_records_affinity_score_only1(int score) {
    return 'Afinidade $score';
  }

  @override
  String world_records_relationship_stage1(int stage) {
    return 'Nível de relação $stage';
  }

  @override
  String get world_records_local_memo_read_failed1 =>
      'Não foi possível carregar a nota local';

  @override
  String get world_records_memo_saved_local1 => 'Nota salva neste dispositivo';

  @override
  String get world_records_memo_save_failed1 =>
      'Não foi possível salvar a nota';

  @override
  String get world_records_memo_unsaved1 => 'Nota não salva';

  @override
  String get world_records_memo_save_before_exit1 => 'Salvar antes de sair?';

  @override
  String get world_records_continue_editing1 => 'Continuar editando';

  @override
  String get world_records_save_and_exit1 => 'Salvar e sair';

  @override
  String get world_records_world_memo_title1 => 'Nota para este mundo';

  @override
  String get world_records_save1 => 'Salvar';

  @override
  String get world_records_memo_local_disclaimer1 =>
      'Nota privada | Esta versão é salva apenas neste dispositivo, sem envio à IA nem sincronização entre dispositivos.';

  @override
  String get world_records_memo_hint1 =>
      'Anote pistas, planos ou o que deseja dizer aos personagens…';

  @override
  String get world_records_narrator_short1 => 'Narrador';

  @override
  String get world_records_summary_service_missing1 =>
      'O serviço de resumo (worldStoryMemory) ainda não foi implantado. Implante-o e abra novamente.';

  @override
  String get world_records_summary_load_failed1 =>
      'Não foi possível carregar o resumo. Tente novamente mais tarde.';

  @override
  String get world_records_summary_intro1 =>
      'Cada encontro e escolha faz parte da história. Experiências e relações importantes ficam registradas aqui enquanto sua jornada continua.';

  @override
  String get world_records_summary_empty1 =>
      'Sua história continua. Capítulos marcantes aparecerão aqui em breve.';

  @override
  String get world_search_title1 => 'Pesquisar conversas';

  @override
  String get world_search_hint1 =>
      'Pesquisar personagens, diálogos ou narração';

  @override
  String get world_search_clear1 => 'Limpar pesquisa';

  @override
  String get world_search_start1 => 'Digite uma palavra-chave para pesquisar';

  @override
  String world_search_results1(int count) {
    return '$count resultados encontrados';
  }

  @override
  String get world_search_empty_prompt1 =>
      'Pesquisar jogadores, personagens e narração';

  @override
  String get world_search_no_results1 => 'Nenhuma conversa correspondente';

  @override
  String get world_search_unknown_speaker1 => 'Personagem desconhecido';

  @override
  String get world_search_collapse1 => 'Recolher';

  @override
  String get world_search_expand1 => 'Expandir';

  @override
  String get world_search_scope1 =>
      'Âmbito da pesquisa: as últimas 200 mensagens carregadas no chat';

  @override
  String get world_menu_subtitle1 =>
      'Mundo aberto · Recursos liberados gradualmente';

  @override
  String get worldAboutUsTitle => 'Sobre nós';

  @override
  String get worldAboutUsAddMemory => 'Adicionar memória';

  @override
  String get worldAboutUsEditMemory => 'Editar memória';

  @override
  String get worldAboutUsAddSharedMemory => 'Adicionar memória compartilhada';

  @override
  String get worldAboutUsEditSharedMemory => 'Editar memória compartilhada';

  @override
  String get worldAboutUsMemoryHint =>
      'Registre relacionamentos ou acontecimentos compartilhados que mereçam ser lembrados na história deste mundo';

  @override
  String get worldAboutUsCancel => 'Cancelar';

  @override
  String get worldAboutUsSave => 'Salvar';

  @override
  String get worldAboutUsDelete => 'Excluir';

  @override
  String get worldAboutUsSaved => 'Memória compartilhada salva';

  @override
  String worldAboutUsSaveFailed(String error) {
    return 'Não foi possível salvar: $error';
  }

  @override
  String get worldAboutUsSavePermissionHint =>
      ' (Verifique as regras de acesso do Firestore.)';

  @override
  String get worldAboutUsDeleteConfirmTitle => 'Excluir memória compartilhada?';

  @override
  String get worldAboutUsDeleteConfirmBody =>
      'Após a exclusão, a IA não poderá mais consultar esta memória.';

  @override
  String get worldAboutUsDeleted => 'Memória compartilhada excluída';

  @override
  String worldAboutUsDeleteFailed(String error) {
    return 'Não foi possível excluir: $error';
  }

  @override
  String get worldAboutUsSignInRequired =>
      'Entre na sua conta para ver as memórias compartilhadas.';

  @override
  String get worldAboutUsDescription =>
      'As memórias compartilhadas desta sala de história ficam aqui.';

  @override
  String worldAboutUsLoadFailed(String error) {
    return 'Não foi possível carregar as memórias. Verifique as permissões do Firestore: $error';
  }

  @override
  String get worldAboutUsEmpty => 'Ainda não há memórias compartilhadas.';

  @override
  String get worldAboutUsEditTooltip => 'Editar memória';

  @override
  String get worldAboutUsDeleteTooltip => 'Excluir memória';

  @override
  String get weeklyRecommendations => 'Recomendações da Semana';

  @override
  String get profile_delete_confirm_message =>
      'Esta ação não pode ser desfeita. A identidade será desvinculada das conversas que a utilizam, mas o histórico de conversas será mantido.';

  @override
  String get world_menu_chat_section1 => 'Chat';

  @override
  String get world_menu_search1 => 'Pesquisar conversas';

  @override
  String get world_menu_save_transcript1 => 'Salvar histórico de conversas';

  @override
  String get world_menu_memories_background1 => 'Memórias e planos de fundo';

  @override
  String get world_menu_relations_section1 => 'Relações do mundo';

  @override
  String get world_menu_story_summary1 => 'Resumo da história';

  @override
  String get world_menu_relationships1 => 'Relações entre personagens';

  @override
  String get world_menu_memos1 => 'Anotações';

  @override
  String get world_menu_memory_section1 => 'Gerenciar memórias';

  @override
  String get world_menu_reset_progress1 => 'Redefinir progresso do mundo';

  @override
  String get world_chat_book_confirm1 => 'OK';

  @override
  String get world_custom_scene_title_required1 =>
      'Insira um título para a cena.';

  @override
  String get world_custom_scene_description_required1 =>
      'Insira uma descrição da cena.';

  @override
  String get world_custom_scene_save_failed1 =>
      'Não foi possível salvar. Tente novamente mais tarde.';

  @override
  String get world_custom_scene_edit_title1 => 'Editar cena';

  @override
  String get world_custom_scene_add_title1 => 'Adicionar cena';

  @override
  String get world_discovery_share_desc1 =>
      'Entre no mundo aberto de um criador e comece sua própria história.';

  @override
  String world_discovery_share_text1(
      String title, String description, String link) {
    return 'Lianlian Shiguang · Convite para o Mundo Aberto\n\n“$title”\n\n$description\n\nExplore agora: $link';
  }

  @override
  String get world_discovery_brand1 => 'Lianlian Shiguang';

  @override
  String get world_discovery_invite1 => 'Convite para o Mundo Aberto';

  @override
  String get world_discovery_scan1 => 'Escaneie para baixar';

  @override
  String get world_discovery_cancel1 => 'Cancelar';

  @override
  String get world_discovery_share_button1 => 'Compartilhar convite';

  @override
  String get world_discovery_share_missing_card1 =>
      'Cartão de convite não encontrado';

  @override
  String get world_discovery_share_image_failed1 =>
      'Não foi possível gerar a imagem para compartilhar';

  @override
  String get world_discovery_share_failed1 =>
      'Não foi possível compartilhar o convite. Tente novamente.';

  @override
  String get world_discovery_story_open1 => 'Início da história';

  @override
  String get world_discovery_story_unset1 =>
      'O início da história não foi definido';

  @override
  String get world_discovery_first_unset1 => 'A fala inicial não foi definida';

  @override
  String get world_discovery_background_title1 =>
      'Cenário e descrição do mundo';

  @override
  String world_discovery_era1(String era) {
    return 'Época: $era';
  }

  @override
  String get world_discovery_background_unset1 =>
      'O cenário do mundo não foi definido';

  @override
  String get world_discovery_background_full1 => 'História completa do mundo';

  @override
  String get world_discovery_people_unset1 => 'Ainda não há personagens';

  @override
  String get world_discovery_people_intro1 => 'Apresentação dos personagens';

  @override
  String get world_discovery_appearance_unset1 => 'Aparência não informada';

  @override
  String get world_discovery_creator_unset1 => 'Não há informações do criador';

  @override
  String get world_discovery_creator1 => 'Criador';

  @override
  String get world_discovery_creator_load_failed1 =>
      'Não foi possível carregar os dados do criador';

  @override
  String world_discovery_world_load_failed1(String error) {
    return 'Falha ao carregar o mundo aberto: $error';
  }

  @override
  String get world_discovery_unpublished1 => 'Este mundo não é público';

  @override
  String get world_discovery_open_world1 => 'Mundo Aberto';

  @override
  String get world_discovery_share_tooltip1 => 'Compartilhar mundo aberto';

  @override
  String get world_discovery_world_background1 => 'Cenário do Mundo';

  @override
  String get world_edit_custom_status_title1 =>
      'Formato de resposta / barra de estado personalizados';

  @override
  String get world_edit_custom_status_hint1 =>
      'Opcional. Defina um modelo de barra de estado para as interações no mundo, como horário, local e estado dos personagens. Este conteúdo não faz parte da descrição pública.';

  @override
  String get world_edit_custom_status_field1 =>
      'Conteúdo da barra de estado personalizada';

  @override
  String get world_discovery_not_playable1 =>
      'Este mundo aberto ainda não está disponível para jogar.';

  @override
  String get world_discovery_enter1 => 'Entrar no Mundo';

  @override
  String get world_edit_login_required1 => 'Inicie sessão primeiro';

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
  String get world_edit_save_draft_question1 => 'Guardar rascunho?';

  @override
  String get world_edit_save_draft_explain1 =>
      'Guardar este mundo antes de sair? As alterações não guardadas serão perdidas.';

  @override
  String get world_edit_discard1 => 'Não guardar';

  @override
  String get world_edit_cancel1 => 'Cancelar';

  @override
  String get world_edit_save_draft1 => 'Guardar rascunho';

  @override
  String get world_edit_world_name1 => 'Nome do mundo aberto *';

  @override
  String get world_edit_world_images1 =>
      'World images (up to 6; first image is the cover)';

  @override
  String get world_edit_cover1 => 'Capa';

  @override
  String get world_edit_set_cover1 => 'Definir como capa';

  @override
  String get world_edit_short_pitch1 =>
      'One-line card description (optional, up to 60 characters)';

  @override
  String get world_edit_public_summary1 => 'Public world description ';

  @override
  String get world_edit_creator_message_optional1 =>
      'Mensagem do criador (opcional)';

  @override
  String get world_discovery_creator_message1 => 'Mensagem do criador';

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
  String get world_edit_main_characters1 => 'Personagens principais';

  @override
  String get world_edit_main_subtitle1 =>
      'Important characters who appear frequently in this world';

  @override
  String get world_edit_npc_subtitle1 =>
      'Other characters who may become interaction partners as the story unfolds';

  @override
  String world_edit_people_count1(int count) {
    return '$count personagens';
  }

  @override
  String get world_edit_role_unset1 => 'Role / occupation not set';

  @override
  String get world_edit_remove_person1 => 'Remove character';

  @override
  String world_edit_add_person1(String type) {
    return 'Adicionar $type';
  }

  @override
  String get world_edit_add_secret1 => 'Adicionar capítulo secreto';

  @override
  String get world_edit_edit_secret1 => 'Editar capítulo secreto';

  @override
  String get world_edit_chapter_title1 => 'Título do capítulo *';

  @override
  String get world_edit_unlock_condition1 =>
      'Unlock condition (description for server evaluation) *';

  @override
  String get world_edit_secret_content1 => 'Conteúdo secreto *';

  @override
  String get world_edit_confirm1 => 'Confirmar';

  @override
  String get world_edit_story_opening1 => 'Início da história *';

  @override
  String get world_edit_first_line1 => 'Primeira fala da história *';

  @override
  String get world_edit_secret_chapters1 => 'Capítulos secretos';

  @override
  String get world_edit_secret_explain1 =>
      'Secret chapters are stored privately. Publishing the world does not reveal them; players must meet story conditions to unlock them.';

  @override
  String get world_edit_add_secret_max1 => 'Add secret chapter (up to 12)';

  @override
  String get world_edit_publish_settings1 => 'Definições de publicação';

  @override
  String get world_edit_private_world1 => 'Mundo privado';

  @override
  String get world_edit_private_world_desc1 =>
      'Só pode jogar e testar; outros jogadores não podem entrar';

  @override
  String get world_edit_public_world1 => 'Mundo público';

  @override
  String get world_edit_public_world_desc1 =>
      'Outros jogadores podem entrar e seguir histórias independentes';

  @override
  String get world_edit_create_world1 => 'Criar mundo aberto';

  @override
  String get world_edit_basic_tab1 => 'Definições básicas';

  @override
  String get world_edit_characters_tab1 => 'Personagens do mundo';

  @override
  String get world_edit_story_tab1 => 'Definições da história';

  @override
  String get world_edit_publish_world1 => 'Publicar mundo aberto';

  @override
  String get world_edit_name_required1 => 'Introduza o nome da personagem';

  @override
  String world_edit_edit_person1(String type) {
    return 'Editar $type';
  }

  @override
  String get world_edit_upload_photo1 =>
      'Carregar foto da personagem (opcional)';

  @override
  String get world_edit_allow_photo1 =>
      'Allow generating other images from this character\'s photo';

  @override
  String get world_edit_allow_photo_explain1 =>
      'Use this character\'s photo as a reference only when appropriate for the story. Chatting and ordinary gifts still work if disabled. Set separately for each character.';

  @override
  String get world_edit_name1 => 'Nome *';

  @override
  String get world_edit_gender1 => 'Género / identidade de género';

  @override
  String get world_edit_birthday1 => 'Aniversário (ex.: 16 de maio)';

  @override
  String get world_edit_age1 => 'Idade';

  @override
  String get world_edit_role1 => 'Papel / profissão';

  @override
  String get world_edit_appearance1 => 'Aparência';

  @override
  String get world_edit_personality1 => 'Personalidade e perfil';

  @override
  String get world_edit_background1 => 'História anterior';

  @override
  String get world_edit_relationships1 => 'Relações com outras personagens';

  @override
  String get world_edit_speech_style1 => 'Forma de falar / tom';

  @override
  String get world_edit_dialogue_examples1 => 'Exemplos de diálogo (para a IA)';

  @override
  String get world_edit_save_person1 => 'Guardar personagem';

  @override
  String get world_edit_tag_mystery1 => 'Suspense';

  @override
  String get world_edit_tag_horror1 => 'Terror';

  @override
  String get world_edit_tag_romance1 => 'Romance';

  @override
  String get world_edit_tag_modern_fantasy1 => 'Fantasia urbana';

  @override
  String get world_edit_tag_school1 => 'Escola';

  @override
  String get world_edit_tag_ensemble1 => 'Elenco coletivo';

  @override
  String get world_edit_tag_adventure1 => 'Aventura';

  @override
  String get world_edit_tag_daily1 => 'Dia a dia';

  @override
  String get world_edit_tag_detective1 => 'Mistério';

  @override
  String get world_edit_tag_otherworld1 => 'Outro mundo';

  @override
  String get chooseNpc1 => 'Escolher NPC';

  @override
  String get chooseInteractionTarget1 => 'Escolher personagem';

  @override
  String get unnamedCharacter1 => 'Personagem sem nome';

  @override
  String get chooseTargetFirst1 => 'Escolha um personagem primeiro';

  @override
  String get confirmGift1 => 'Confirmar presente';

  @override
  String giftConfirmDetail1(String target, String gift, int cost) {
    return 'Enviar $gift para $target custa $cost flores. Os pontos só são descontados após uma resposta bem-sucedida da IA.';
  }

  @override
  String get cancel1 => 'Cancelar';

  @override
  String get send1 => 'Enviar';

  @override
  String get sendLocationTitle1 => 'Enviar local (3 flores)';

  @override
  String get customLocation1 => 'Local personalizado';

  @override
  String get confirm1 => 'Confirmar';

  @override
  String get cafe1 => 'Café';

  @override
  String get park1 => 'Parque';

  @override
  String get restaurant1 => 'Restaurante';

  @override
  String get street1 => 'Rua';

  @override
  String get giftHeart1 => 'Coração';

  @override
  String get giftFlower1 => 'Flor';

  @override
  String get giftSun1 => 'Sol';

  @override
  String get giftConfetti1 => 'Confete';

  @override
  String get giftCoffee1 => 'Café';

  @override
  String get giftCake1 => 'Bolo';

  @override
  String get interactionPlayTitle1 => 'Interações';

  @override
  String interactionTargetLabel1(String target) {
    return 'Interagir com: $target';
  }

  @override
  String get intimateInteraction1 => 'Interações próximas';

  @override
  String get poke1 => 'Cutucar';

  @override
  String get hug1 => 'Abraçar';

  @override
  String get holdHands1 => 'Dar as mãos';

  @override
  String get gifts1 => 'Presentes';

  @override
  String get funActivities1 => 'Atividades divertidas';

  @override
  String get sendLocation1 => 'Enviar local';

  @override
  String get diceDuel1 => 'Duelo de dados';

  @override
  String get world_profile_name_too_long1 =>
      'O nome da personagem no mundo deve ter no máximo 40 caracteres. Encurte-o antes de guardar.';

  @override
  String get world_profile_identity_too_long1 =>
      'Os dados da personagem no mundo excedem 2.000 caracteres. Reduza-os antes de guardar.';

  @override
  String get world_relationship_live_title1 => 'Relações entre personagens';

  @override
  String get world_relationship_live_load_failed1 =>
      'Não foi possível carregar as relações. Verifique as permissões do Firestore.';

  @override
  String get world_relationship_live_no_people1 =>
      'Ainda não há personagens criados neste mundo.';

  @override
  String get world_relationship_live_not_met1 =>
      'Relação atual: Ainda não se conheceram';

  @override
  String get world_relationship_live_first_meeting1 => 'Primeiro encontro';

  @override
  String world_relationship_live_current_relation1(String relation) {
    return 'Relação atual: $relation';
  }

  @override
  String get world_relationship_live_thought_title1 =>
      'O que pensa atualmente sobre o jogador';

  @override
  String get world_relationship_live_thought_pending1 =>
      'A impressão se desenvolverá nas próximas interações.';

  @override
  String world_scene_full_load_error1(String error) {
    return 'Falha ao carregar cenas: $error';
  }

  @override
  String get world_scene_full_delete_title1 => 'Excluir cena';

  @override
  String world_scene_full_delete_confirm1(String title) {
    return 'Excluir “$title”?';
  }

  @override
  String get world_scene_full_cancel1 => 'Cancelar';

  @override
  String get world_scene_full_delete1 => 'Excluir';

  @override
  String world_scene_full_delete_error1(String error) {
    return 'Falha ao excluir cena: $error';
  }

  @override
  String get world_scene_full_missing_fields1 =>
      'Preencha o título e a descrição da cena.';

  @override
  String world_scene_full_activate_error1(String error) {
    return 'Falha ao iniciar cena: $error';
  }

  @override
  String get world_scene_full_end_title1 => 'Encerrar cena';

  @override
  String get world_scene_full_end_confirm1 => 'Encerrar a cena atual?';

  @override
  String world_scene_full_end_error1(String error) {
    return 'Falha ao encerrar cena: $error';
  }

  @override
  String get world_scene_full_unnamed1 => 'Cena sem título';

  @override
  String world_scene_full_opening1(String opening) {
    return 'Abertura: $opening';
  }

  @override
  String get world_scene_full_edit1 => 'Editar';

  @override
  String get world_scene_full_start1 => 'Iniciar cena';

  @override
  String get world_scene_full_creator_empty1 => 'Ainda não há cenas do criador';

  @override
  String get world_scene_full_custom_empty1 => 'Você ainda não criou cenas';

  @override
  String get world_scene_full_add1 => 'Nova cena';

  @override
  String get world_scene_full_page_title1 => 'Cenas';

  @override
  String get world_scene_full_creator_tab1 => 'Cenas do criador';

  @override
  String get world_scene_full_custom_tab1 => 'Minhas cenas';

  @override
  String world_scene_full_active1(String title) {
    return 'Cena ativa: $title';
  }

  @override
  String get world_scene_required1 => 'Insira o título e a descrição da cena';

  @override
  String get world_scene_title1 => 'Cenas';

  @override
  String get world_scene_beta_notice1 =>
      'Beta de cenas do mundo: as cenas começam usando a IA do chat do mundo. O salvamento exclusivo e a API oficial de início ainda não estão disponíveis.';

  @override
  String get world_scene_creator_scenes1 => 'Cenas do criador';

  @override
  String get world_scene_no_creator_scenes1 =>
      'Nenhuma cena do criador está disponível neste mundo';

  @override
  String get world_scene_custom_scenes1 => 'Criar sua própria cena';

  @override
  String get world_scene_name1 => 'Título da cena';

  @override
  String get world_scene_setup1 =>
      'Contexto, local, personagens e situação inicial';

  @override
  String get world_scene_start1 => 'Iniciar cena';

  @override
  String get worldSearchTitle1 => 'Pesquisar mundos abertos';

  @override
  String get worldSearchHint1 => 'Pesquise mundos, criadores ou tags';

  @override
  String get worldSearchClear1 => 'Limpar pesquisa';

  @override
  String get worldSearchEmpty1 => 'Nenhum mundo aberto encontrado';

  @override
  String get worldSearchTrending1 => 'Mundos populares';

  @override
  String get worldSearchResults1 => 'Resultados da pesquisa';

  @override
  String get worldSearchUnnamed1 => 'Mundo sem nome';

  @override
  String worldSearchCreator1(String creator) {
    return 'Criador: $creator';
  }

  @override
  String get world_secret_chapters_title1 => 'Capítulos secretos';

  @override
  String get world_secret_chapters_close1 => 'Fechar';

  @override
  String get world_secret_chapters_read_failed1 =>
      'Não é possível ler este capítulo secreto agora';

  @override
  String get world_secret_chapters_retry1 =>
      'Falha ao carregar. Toque para tentar novamente';

  @override
  String get world_secret_chapters_empty1 =>
      'O criador ainda não adicionou capítulos secretos';

  @override
  String world_secret_chapters_locked_chapter1(String number) {
    return 'Capítulo $number · ???';
  }

  @override
  String get world_secret_chapters_unlocked1 => 'Desbloqueado · Toque para ler';

  @override
  String get world_secret_chapters_locked1 =>
      'Bloqueado · Continue explorando a história';

  @override
  String world_timeline_load_failed1(String error) {
    return 'Não foi possível carregar o resumo: $error';
  }

  @override
  String get world_timeline_edit_summary1 => 'Editar resumo da história';

  @override
  String get world_timeline_cancel1 => 'Cancelar';

  @override
  String get world_timeline_save1 => 'Salvar';

  @override
  String world_timeline_save_failed1(String error) {
    return 'Falha ao salvar: $error';
  }

  @override
  String get world_timeline_delete_summary1 => 'Excluir resumo';

  @override
  String get world_timeline_delete_confirm1 =>
      'Excluir este registro da história?';

  @override
  String get world_timeline_delete1 => 'Excluir';

  @override
  String world_timeline_delete_failed1(String error) {
    return 'Falha ao excluir: $error';
  }

  @override
  String get world_timeline_our_story1 => 'Nossa História';

  @override
  String get world_timeline_retry1 => 'Tentar novamente';

  @override
  String get world_timeline_empty1 =>
      'A história ainda está se desenrolando. Novos registros aparecerão conforme ela avança.';

  @override
  String get world_timeline_recent1 => 'Registro recente';

  @override
  String get world_timeline_edit1 => 'Editar';

  @override
  String get echo_login_to_post1 => 'Entre para deixar um eco temporal';

  @override
  String get echo_limit1 =>
      'Cada jogador pode deixar até 3 ecos no mesmo mundo aberto';

  @override
  String get echo_count_fail1 =>
      'Não foi possível verificar a quantidade de ecos. Tente novamente mais tarde.';

  @override
  String get echo_compose_title1 => 'Deixar um eco temporal';

  @override
  String get echo_compose_desc1 =>
      'Escolha um cartão e escreva algo que queira deixar registrado.';

  @override
  String get echo_compose_hint1 => 'O que você gostaria de dizer neste mundo?';

  @override
  String get echo_send1 => 'Publicar eco';

  @override
  String get echo_player1 => 'Jogador';

  @override
  String get echo_sent1 => 'Seu eco temporal foi publicado';

  @override
  String get echo_post_fail1 =>
      'Não foi possível publicar. Verifique as permissões e a conexão.';

  @override
  String get echo_login1 => 'Entre na sua conta';

  @override
  String get echo_like_fail1 => 'Falha ao curtir';

  @override
  String get echo_delete_title1 => 'Excluir este eco temporal?';

  @override
  String get echo_delete_warning1 => 'Esta ação não pode ser desfeita.';

  @override
  String get echo_cancel1 => 'Cancelar';

  @override
  String get echo_delete1 => 'Excluir';

  @override
  String get echo_deleted1 => 'Eco temporal excluído';

  @override
  String get echo_delete_fail1 => 'Falha ao excluir';

  @override
  String get echo_reason_inappropriate1 => 'Conteúdo inadequado';

  @override
  String get echo_reason_harassment1 => 'Assédio ou agressão';

  @override
  String get echo_reason_spam1 => 'Spam';

  @override
  String get echo_reason_other1 => 'Outro';

  @override
  String get echo_report_title1 => 'Denunciar eco temporal';

  @override
  String get echo_already_reported1 => 'Você já denunciou este eco';

  @override
  String get echo_report_received1 => 'Denúncia recebida';

  @override
  String get echo_report_fail1 => 'Falha ao denunciar';

  @override
  String get echo_options1 => 'Opções do eco';

  @override
  String get echo_delete_option1 => 'Excluir eco';

  @override
  String get echo_report_option1 => 'Denunciar eco';

  @override
  String get echo_wall_title1 => 'Ecos temporais';

  @override
  String get echo_add1 => 'Deixar um eco';

  @override
  String get echo_load_fail1 =>
      'Não foi possível carregar os ecos. Verifique as permissões do Firestore.';

  @override
  String get echo_empty1 => 'Ainda não há ecos. Deixe a primeira história.';

  @override
  String get store_pack_30_name1 => 'Pacote Primeiro Encontro';

  @override
  String get store_pack_70_name1 => 'Pacote Paquera';

  @override
  String get store_pack_120_name1 => 'Pacote Coração Acelerado';

  @override
  String get store_pack_190_name1 => 'Pacote Amor Apaixonado';

  @override
  String get store_pack_250_name1 => 'Pacote Alma Gêmea';

  @override
  String get store_pack_330_name1 => 'Pacote Devoção';

  @override
  String get store_pack_450_name1 => 'Pacote Confiança';

  @override
  String get store_pack_520_name1 => 'Pacote Eu Te Amo';

  @override
  String get store_pack_690_name1 => 'Pacote Lua de Mel';

  @override
  String get store_pack_720_name1 => 'Pacote Promessa';

  @override
  String get store_pack_750_name1 => 'Pacote Juntos';

  @override
  String get store_pack_830_name1 => 'Pacote Amor Profundo';

  @override
  String get store_pack_990_name1 => 'Pacote Amor Duradouro';

  @override
  String get store_pack_1050_name1 => 'Pacote Amor Único';

  @override
  String get store_pack_1290_name1 => 'Pacote Amor Verdadeiro';

  @override
  String get store_pack_1314_name1 => 'Pacote Para Toda a Vida';

  @override
  String get store_pack_1930_name1 => 'Pacote Juramento';

  @override
  String get store_pack_2990_name1 => 'Pacote Amantes Eternos';

  @override
  String get characterEditWorldLore =>
      'Ambientação do Mundo (Configuração Interna)';

  @override
  String get characterEditWorldLoreDescription =>
      'Contexto, regras, locais e acontecimentos do mundo usados pela IA na interpretação de personagens. Este conteúdo não aparece no cartão de perfil da personagem.';

  @override
  String get characterEditWorldLoreHint =>
      'Ex.: contexto do mundo, facções e organizações, regras especiais, acontecimentos importantes…';

  @override
  String get shop_monthly_v2_name => 'Pacto Lunar';

  @override
  String get shop_monthly_v2_renewal =>
      'Válido por 30 dias. Renovação manual, sem cobrança automática.';

  @override
  String get monthly_v2_daily_title => 'Presente diário';

  @override
  String get monthly_v2_daily_desc =>
      'Resgate 30 Flores por dia no Diário de Batimentos durante os 30 dias de validade do passe.';

  @override
  String get monthly_v2_topup_title => 'Bônus de recarga';

  @override
  String get monthly_v2_topup_desc =>
      'Ganhe 5% a mais em cada pacote de Flores durante a validade, sem limite de compras. Acumula com o bônus da primeira compra de cada pacote.';

  @override
  String get monthly_v2_collection_title => 'Coleção exclusiva';

  @override
  String get monthly_v2_collection_desc =>
      'Uma moldura de avatar, 8 figurinhas e um fundo de chat. Resgate na caixa de correio para guardar para sempre. Cada conjunto só pode ser resgatado uma vez.';

  @override
  String get monthly_v2_badge_title => 'Emblema do Pacto Lunar';

  @override
  String get monthly_v2_badge_desc =>
      'Exibido enquanto o passe estiver ativo e ocultado ao expirar.';

  @override
  String get monthly_v2_max_total =>
      'Até 1.150 Flores se resgatar todos os dias';

  @override
  String get shop_v2_preview =>
      'Prévia de teste de 1º de dezembro · Use o pagamento de teste da plataforma';

  @override
  String shop_first_bonus_percent(int percent) {
    return '1ª compra +$percent%';
  }

  @override
  String shop_member_bonus_percent(int percent) {
    return 'Membro +$percent%';
  }

  @override
  String get monthly_v2_task_locked =>
      'Ative o Pacto Lunar para desbloquear esta tarefa.';

  @override
  String get heartbeat_tasks_load_failed =>
      'Não foi possível carregar as tarefas. Volte e tente novamente.';

  @override
  String get passGuideV2Title => 'Para quem é o passe?';

  @override
  String get passGuideV2Content =>
      'Se você conversa diariamente, recarrega com frequência ou gosta de colecionar, o passe ajuda a planejar o orçamento de chat. Se as recompensas gratuitas já são suficientes, não é necessário comprá-lo.';

  @override
  String get monthly_v2_collection_claim =>
      'Resgate sua coleção exclusiva na caixa de correio.';

  @override
  String reward_claim_named(String name) {
    return 'Resgatado: $name';
  }

  @override
  String get comment_photo_reload => 'Recarregar';

  @override
  String get limited_memory_permission =>
      'Não é possível gerar esta memória agora. Verifique os requisitos do evento e do personagem.';

  @override
  String get limited_memory_conditions =>
      'O evento, o custo ou o saldo de flores pode ter mudado. Verifique e tente novamente.';

  @override
  String get limited_memory_data_changed =>
      'Os dados mudaram. Confira novamente a imagem do personagem e as configurações do evento.';

  @override
  String get limited_memory_status_unknown =>
      'Não foi possível confirmar o resultado. Consulte o status novamente.';

  @override
  String get limited_memory_refunded =>
      'A última geração falhou. O reembolso foi concluído.';

  @override
  String get limited_memory_generate_again => 'Gerar outra memória exclusiva';

  @override
  String get limited_memory_generate => 'Gerar memória exclusiva';

  @override
  String limited_memory_confirm_cost(int cost) {
    return 'Custa $cost flores. Cada cartão pode variar. Cartões salvos não serão substituídos; falhas serão reembolsadas automaticamente. Gerar?';
  }

  @override
  String get limited_memory_confirm_generate => 'Confirmar geração';

  @override
  String get limited_memory_pending_short =>
      'Uma memória já está em processamento. Consulte mais tarde.';

  @override
  String get limited_memory_weaving => 'Criando sua memória especial…';

  @override
  String limited_memory_count(int count) {
    return 'Memórias exclusivas colecionadas: $count';
  }

  @override
  String get limited_memory_latest => 'Ver última memória';

  @override
  String get limited_memory_all_collection => 'Ver toda a coleção';

  @override
  String get limited_memory_pending =>
      'Uma memória está em processamento na sua conta. Consulte depois. Não pague duas vezes.';

  @override
  String get limited_memory_refresh => 'Consultar status novamente';

  @override
  String get limited_memory_reference =>
      'Escolher uma imagem de referência do personagem';

  @override
  String get limited_memory_no_image =>
      'Este personagem não tem imagens utilizáveis no momento.';

  @override
  String limited_memory_cost(int cost) {
    return 'Por geração: $cost flores';
  }

  @override
  String limited_memory_generate_again_cost(int cost) {
    return 'Gerar novamente · $cost flores';
  }

  @override
  String limited_memory_generate_cost(int cost) {
    return 'Gerar memória exclusiva · $cost flores';
  }

  @override
  String get limited_memory_regenerate_note =>
      'Gere novamente durante o evento ou exclua cartões da coleção.';

  @override
  String get limited_memory_unavailable =>
      'A geração está indisponível neste evento ou capítulo. As coleções existentes continuam acessíveis.';

  @override
  String get limited_memory_image_retry =>
      'Imagem indisponível. Tente novamente na coleção.';

  @override
  String get limited_memory_saved =>
      'Salvo permanentemente no seu arquivo Shiguang';

  @override
  String get limited_memory_view_collection => 'Ver coleção';

  @override
  String get limited_memory_delete_title => 'Excluir memória exclusiva?';

  @override
  String get limited_memory_delete_notice =>
      'A exclusão é permanente e as flores gastas não serão devolvidas. Você pode pagar para gerar novamente durante o evento. As demais coleções não serão afetadas.';

  @override
  String get limited_memory_delete => 'Excluir memória exclusiva';

  @override
  String get role_agreement_call_loading =>
      'Chamada do personagem · Carregando…';

  @override
  String get role_agreement_call_decline => 'Recusar';

  @override
  String get role_agreement_call_answer => 'Atender';

  @override
  String get role_agreement_call_connecting => 'Conectando…';

  @override
  String get role_agreement_call_title =>
      'Compromisso Shiguang · Chamada do personagem';

  @override
  String get role_agreement_call_ringing => 'Ligando para você…';

  @override
  String get role_agreement_call_cost => '20 flores serão cobradas ao conectar';

  @override
  String role_agreement_call_decline_error(String error) {
    return 'Não foi possível recusar: $error';
  }

  @override
  String role_agreement_call_answer_error(String error) {
    return 'Não foi possível atender: $error';
  }

  @override
  String role_agreement_call_open_error(String error) {
    return 'Não foi possível abrir a chamada agendada: $error';
  }

  @override
  String get role_agreement_call_missing =>
      'Chamada agendada não encontrada. Crie o compromisso novamente.';

  @override
  String get role_agreement_call_unavailable =>
      'Não é possível atender agora. Tente mais tarde.';

  @override
  String get role_agreement_call_already_answered =>
      'Esta chamada já foi atendida.';

  @override
  String get role_agreement_call_closed => 'A tela da chamada foi fechada';

  @override
  String get role_agreement_missing =>
      'Compromisso do personagem não encontrado';

  @override
  String get role_agreement_call_ended_or_early =>
      'A chamada agendada terminou ou ainda não chegou a hora';

  @override
  String get role_agreement_call_character_missing =>
      'Personagem da chamada não encontrado';

  @override
  String get role_agreement_modify_confirm => 'Alterar compromisso Shiguang?';

  @override
  String role_agreement_original_time(String time) {
    return 'Original: $time';
  }

  @override
  String role_agreement_new_time(String time) {
    return 'Alterar para: $time';
  }

  @override
  String get role_agreement_keep_call => 'Manter o método de chamada original';

  @override
  String get role_agreement_keep_notification =>
      'Manter o lembrete gratuito original';

  @override
  String get role_agreement_modify_note =>
      'Até confirmar, o compromisso original não muda e não será criada outra chamada.';

  @override
  String get role_agreement_keep_original => 'Manter compromisso original';

  @override
  String get role_agreement_future_time => 'Escolha uma data e hora futuras';

  @override
  String role_agreement_modify_error(String error) {
    return 'Falha ao alterar. Compromisso original mantido: $error';
  }

  @override
  String get role_agreement_updating => 'Atualizando…';

  @override
  String get role_agreement_create => 'Criar compromisso Shiguang?';

  @override
  String get role_agreement_confirm_datetime => 'Confirme a data e a hora';

  @override
  String get role_agreement_free_notification =>
      'Lembrete do personagem por mensagem (grátis)';

  @override
  String get role_agreement_paid_call =>
      'Chamada do personagem (20 flores ao atender)';

  @override
  String get role_agreement_schedule_note =>
      'Uma notificação será agendada após confirmar. A chamada só custa 20 flores após confirmar o atendimento.';

  @override
  String role_agreement_save_error(String error) {
    return 'Não foi possível salvar o compromisso: $error';
  }

  @override
  String get role_agreement_confirm => 'Confirmar compromisso';

  @override
  String get role_agreement_modified =>
      'Compromisso atualizado. Não haverá aviso no horário original.';

  @override
  String get role_agreement_created =>
      'Compromisso criado! Veja os compromissos no memorando do personagem.';

  @override
  String get role_agreement_dnd_on => 'Não perturbe ativado (23:00–08:00)';

  @override
  String get role_agreement_dnd_settings => 'Configurações de não perturbe';

  @override
  String get role_agreement_dnd_title => 'Não perturbe para compromissos';

  @override
  String get role_agreement_dnd_disable_note =>
      'Não perturbe está ativo das 23:00 às 08:00. Compromissos nesse período não enviam avisos nem chamadas e não serão repetidos depois. Desativar?';

  @override
  String get role_agreement_dnd_enable_note =>
      'Ativar não perturbe das 23:00 às 08:00? Compromissos serão marcados como não enviados e chamadas não serão repetidas.';

  @override
  String get role_agreement_dnd_disable => 'Desativar não perturbe';

  @override
  String get role_agreement_dnd_enable => 'Ativar não perturbe';

  @override
  String role_agreement_dnd_error(String error) {
    return 'Falha ao configurar não perturbe: $error';
  }

  @override
  String get role_agreement_cancel_title =>
      'Cancelar compromisso do personagem?';

  @override
  String get role_agreement_cancel_note =>
      'Após o cancelamento, o compromisso não será realizado.';

  @override
  String get role_agreement_confirm_cancel => 'Confirmar cancelamento';

  @override
  String get role_agreement_cancelled => 'Compromisso do personagem cancelado';

  @override
  String get role_agreement_cannot_edit =>
      'O compromisso começou ou não pode ser alterado';

  @override
  String get role_agreement_chat_missing =>
      'Informações do chat do compromisso não encontradas';

  @override
  String get role_agreement_edit => 'Editar compromisso do personagem';

  @override
  String get role_agreement_edit_datetime => 'Toque para alterar data e hora';

  @override
  String get role_agreement_keep_time => 'Manter horário original';

  @override
  String get role_agreement_time_updated => 'Horário do compromisso atualizado';

  @override
  String get role_agreement_delete_title =>
      'Excluir compromisso do personagem?';

  @override
  String get role_agreement_delete_note =>
      'Avisos não enviados também serão cancelados. A exclusão é irreversível.';

  @override
  String get role_agreement_deleted => 'Compromisso do personagem excluído';

  @override
  String get role_agreement_sign_in =>
      'Entre para ver os compromissos do personagem';

  @override
  String role_agreement_load_error(String error) {
    return 'Não foi possível carregar os compromissos: $error';
  }

  @override
  String get role_agreement_empty => 'Ainda não há compromissos do personagem';

  @override
  String get role_agreement_empty_note =>
      'Combine e confirme um horário de lembrete no chat casual do personagem. O compromisso aparecerá aqui.';

  @override
  String get role_agreement_incoming => 'Chamada do personagem';

  @override
  String get role_agreement_reminder => 'Lembrete por mensagem';

  @override
  String get role_agreement_no_content => 'Sem detalhes do compromisso';

  @override
  String get role_agreement_charge_note =>
      'Confirme a cobrança de 20 flores antes de atender; não há cobrança sem atendimento.';

  @override
  String get role_agreement_time_pending => 'Horário a confirmar';

  @override
  String get role_agreement_status_scheduled => 'Agendado';

  @override
  String get role_agreement_status_pending => 'Lembrete aguardando ativação';

  @override
  String get role_agreement_status_missed => 'Perdida';

  @override
  String get role_agreement_status_ringing => 'Aguardando atendimento';

  @override
  String get role_agreement_status_accepted => 'Em chamada';

  @override
  String get role_agreement_status_refunded =>
      'Falha na conexão (flores devolvidas)';

  @override
  String get role_agreement_status_delivery_failed =>
      'Falha ao enviar notificação';

  @override
  String get role_agreement_status_dnd => 'Não enviado durante não perturbe';

  @override
  String role_agreement_status_unknown(String status) {
    return 'Status: $status';
  }

  @override
  String get role_agreement_status_completed => 'Concluído';

  @override
  String get role_agreement_status_cancelled => 'Cancelado';

  @override
  String get ui_sign_in_again => 'Entre novamente e tente outra vez.';

  @override
  String world_regenerate_insufficient(int price) {
    return 'Flores insuficientes. Regenerar custa $price flores.';
  }

  @override
  String world_regenerate_paid_confirm(int price) {
    return 'As 3 regenerações grátis de hoje acabaram. O modo original custa $price flores. Continuar?';
  }

  @override
  String world_mode_cost_success(int price) {
    return '$price flores por resposta bem-sucedida';
  }

  @override
  String get world_photo_unavailable =>
      'A IA do mundo ainda não aceita envio ou reconhecimento de fotos. A foto não será enviada nem haverá cobrança até a API de mídia estar pronta.';

  @override
  String world_character_state(String name) {
    return '$name · Estado do personagem';
  }

  @override
  String world_delete_segment_confirm(String speaker) {
    return 'Excluir apenas este trecho de “$speaker”? Outros personagens e a narração permanecerão. Não é possível desfazer.';
  }

  @override
  String world_delete_selected_confirm(int count) {
    return 'Excluir os $count trechos selecionados? Personagens e narração não selecionados serão mantidos. Não é possível desfazer.';
  }

  @override
  String world_screenshot_title(String name) {
    return 'Momentos especiais com $name';
  }

  @override
  String world_selected_count(int count) {
    return '$count trechos selecionados (toque para selecionar mais)';
  }

  @override
  String get world_regenerate_tooltip =>
      'Regenerar (3 vezes grátis por dia, depois conforme o modo)';

  @override
  String get world_continue_tooltip =>
      'Continuar resposta (cobrança pelo modo atual)';

  @override
  String world_retry_after_back(String error) {
    return '$error\nVolte e tente novamente.';
  }

  @override
  String get world_brand_footer => 'Lianlian Shiguang · Mundo aberto';

  @override
  String get activity_daily_checkin => 'Check-in diário do evento';

  @override
  String get activity_daily_note =>
      'Faça check-in diário para ganhar recompensas (reinicia às 00:00, horário de Taiwan).';

  @override
  String activity_checkin_success(int amount, String reward) {
    return 'Check-in concluído! Recebeu $amount $reward!';
  }

  @override
  String get activity_checkin_failed => 'Falha no check-in. Tente mais tarde.';

  @override
  String get activity_checkin_closed =>
      'O check-in do evento não está disponível agora';

  @override
  String get activity_checkin_login =>
      'Entre para resgatar recompensas de check-in';

  @override
  String get activity_checkin_load_failed =>
      'Não foi possível carregar o histórico de check-in';

  @override
  String activity_today_reward(String reward) {
    return 'Recompensa de hoje: $reward';
  }

  @override
  String activity_checkin_days(int days) {
    return 'Dias de check-in acumulados: $days';
  }

  @override
  String get activity_checkin_claim => 'Resgatar recompensa de hoje';

  @override
  String get creator_monthly_combined_note =>
      'Publique 3 personagens ou mundos no total para receber 300 flores.';

  @override
  String creator_monthly_breakdown(int characters, int worlds) {
    return 'Personagens públicos: $characters · Mundos públicos: $worlds';
  }

  @override
  String creator_monthly_progress(int count) {
    return 'Obras públicas neste mês: $count / 3';
  }

  @override
  String get creator_monthly_claim => 'Resgatar 300 flores';

  @override
  String get creator_monthly_count_rule =>
      'Personagens e mundos públicos são somados. Cada obra conta uma vez; privadas ou não publicadas ficam de fora.';

  @override
  String get creator_monthly_verify_note =>
      'Após completar 3 obras públicas, resgate 300 flores; o servidor verifica o status da recompensa.';

  @override
  String get role_agreement_tab_memo => 'Minhas notas';

  @override
  String get role_agreement_tab_appointments => 'Compromissos do personagem';

  @override
  String get role_agreement_notice_call =>
      'Compromisso Shiguang · Chamada do personagem';

  @override
  String get role_agreement_notice_reminder =>
      'Lembrete do compromisso Shiguang';

  @override
  String get role_agreement_notice_due => 'Chegou a hora do compromisso';

  @override
  String get role_agreement_notice_view_call => 'Ver chamada';

  @override
  String get role_agreement_notice_view_reminder => 'Ver lembrete';

  @override
  String creator_monthly_remaining(int count) {
    return 'Faltam $count obras públicas';
  }

  @override
  String get limited_memory_character_partial_failure =>
      'Alguns personagens não carregaram. Puxe para baixo para atualizar.';

  @override
  String get limited_memory_character_prompt =>
      'Escolha um personagem com quem conversou para criar uma memória especial do evento.';

  @override
  String limited_memory_character_searching(int checked, int total) {
    return 'Procurando personagens com quem conversou… $checked / $total';
  }

  @override
  String get limited_memory_character_public_chatted =>
      'Personagens públicos com quem conversou';

  @override
  String get limited_memory_character_chat_first =>
      'Converse primeiro com um personagem de que gosta e depois crie uma memória exclusiva.';

  @override
  String get limited_memory_character_chatted =>
      'Personagens com quem conversou';

  @override
  String get social_promotion_invite_title => 'A sua obra já está publicada!';

  @override
  String get social_promotion_invite_body =>
      'Quer que mais jogadores conheçam a sua obra? Podemos divulgá-la gratuitamente!';

  @override
  String get social_promotion_invite_later => 'Talvez mais tarde';

  @override
  String get social_promotion_invite_accept => 'Pedir divulgação';

  @override
  String get social_promotion_unsupported_format =>
      'Formato não suportado. Escolha JPG, PNG, WEBP, MP4 ou MOV.';

  @override
  String get social_promotion_media_limit =>
      'Imagens: até 10 MB; vídeos: até 50 MB.';

  @override
  String get social_promotion_media_size_invalid =>
      'O tamanho do ficheiro não cumpre os limites.';

  @override
  String get social_promotion_incomplete =>
      'Preencha o texto, o ficheiro, o nome e o ID de criador e aceite a autorização.';

  @override
  String get social_promotion_submitted =>
      'Pedido de divulgação enviado. Obrigado pela sua criação!';

  @override
  String get social_promotion_title => 'Programa de divulgação oficial';

  @override
  String get social_promotion_hero_title =>
      'Faça a sua obra chegar a mais pessoas';

  @override
  String get social_promotion_hero_subtitle => 'Toda criação merece ser vista.';

  @override
  String get social_promotion_intro =>
      'Obrigado por criar uma história única em Lianlian Shiguang! Para receber divulgação oficial gratuita, envie um texto e um ficheiro multimédia. O seu nome e ID de criador serão acrescentados automaticamente ao final.';

  @override
  String get social_promotion_no_works =>
      'Ainda não tem obras públicas elegíveis. Publique primeiro uma personagem ou um mundo.';

  @override
  String get social_promotion_work => 'Obra a divulgar';

  @override
  String get social_promotion_world => 'Mundo';

  @override
  String get social_promotion_published => 'Divulgação concluída';

  @override
  String get social_promotion_pending => 'Enviado · A aguardar análise';

  @override
  String get social_promotion_return_reason => 'Motivo da devolução: ';

  @override
  String get social_promotion_incomplete_previous =>
      'O pedido anterior ficou incompleto. Selecione novamente o ficheiro e envie.';

  @override
  String get social_promotion_caption => 'Texto de divulgação';

  @override
  String get social_promotion_caption_hint =>
      'Apresente a sua personagem ou mundo aos jogadores.';

  @override
  String get social_promotion_not_set => 'Não definido';

  @override
  String get social_promotion_creator_id => 'ID de criador';

  @override
  String get social_promotion_appended =>
      'Acrescentado automaticamente ao final do texto, sem precisar de repetir.';

  @override
  String get social_promotion_identity_required =>
      'Defina primeiro o seu nome de utilizador e ID de jogador no perfil.';

  @override
  String get social_promotion_media => 'Material de divulgação';

  @override
  String get social_promotion_video => 'Vídeo';

  @override
  String get social_promotion_image => 'Imagem';

  @override
  String get social_promotion_preview => 'Pré-visualização do ficheiro';

  @override
  String get social_promotion_preview_unavailable =>
      'Este dispositivo não permite a pré-visualização, mas pode enviar o ficheiro original.';

  @override
  String get social_promotion_preview_original => 'Pré-visualizar original';

  @override
  String get social_promotion_upload => 'Enviar uma imagem ou um vídeo';

  @override
  String get social_promotion_replace => 'Substituir ficheiro';

  @override
  String get social_promotion_format_limits =>
      'JPG / PNG / WEBP: 10 MB · MP4 / MOV: 50 MB';

  @override
  String get social_promotion_media_use => 'Como usamos o seu material';

  @override
  String get social_promotion_images_use =>
      'Imagens: adicionaremos o título Lianlian Shiguang, o anúncio da nova personagem ou mundo e o seu nome de criador.';

  @override
  String get social_promotion_videos_use =>
      'Vídeos: a obra original será mantida sem alterações. O material será usado na divulgação oficial no Instagram e Threads.';

  @override
  String get social_promotion_consent =>
      'Confirmo que tenho os direitos de utilização do material e autorizo a equipa oficial a usar o texto e o ficheiro enviados na divulgação nas redes sociais descrita acima.';

  @override
  String get social_promotion_sending => 'A enviar… Não saia desta página';

  @override
  String get social_promotion_submit => 'Enviar pedido de divulgação';

  @override
  String get social_promotion_footer =>
      'Gratuita · Opcional · Publicação após análise oficial';

  @override
  String get social_promotion_studio_entry =>
      'Pedir divulgação oficial gratuita';

  @override
  String social_promotion_load_failed(String error) {
    return 'Não foi possível carregar as obras: $error';
  }

  @override
  String social_promotion_status_failed(String error) {
    return 'Não foi possível carregar o estado do pedido: $error';
  }

  @override
  String social_promotion_select_failed(String error) {
    return 'Não foi possível selecionar o ficheiro: $error';
  }

  @override
  String social_promotion_submit_failed(String error) {
    return 'Não foi possível concluir o pedido: $error';
  }

  @override
  String get social_promotion_file_type => 'Imagem / vídeo';

  @override
  String get world_secret_required_field => 'Este campo é obrigatório';

  @override
  String get world_secret_editor_explanation =>
      'Escreva o conteúdo do capítulo secreto. A IA compara-o primeiro com acontecimentos reais da história. Pode adicionar uma condição alternativa de desbloqueio, avaliada se o conteúdo não cumprir o critério. Ambas exigem provas reais da história.';

  @override
  String get world_secret_backup_condition =>
      'Condição alternativa de desbloqueio (opcional)';

  @override
  String get world_secret_condition_hint =>
      'Só será desbloqueado quando a história cumprir realmente a condição; números ou palavras-chave não bastam.';

  @override
  String get world_secret_locked_toast => 'Ainda não foi desbloqueado';

  @override
  String get world_secret_untitled => 'Capítulo sem título';

  @override
  String world_secret_chapter_label(String number, String title) {
    return 'Capítulo $number · $title';
  }

  @override
  String world_secret_unlock_count(int unlocked, int total) {
    return 'Desbloqueados: $unlocked / $total';
  }

  @override
  String get call_realtime_status => 'Chamada em tempo real';

  @override
  String call_realtime_speaking(String name) {
    return '$name está falando';
  }

  @override
  String call_realtime_unavailable(String name) {
    return '$name não pode atender no momento.';
  }

  @override
  String get role_agreement_no_reschedule_target =>
      'Não há compromissos futuros para editar. Crie um primeiro.';

  @override
  String get role_agreement_multiple_reschedule_targets =>
      'Há vários compromissos. Escolha qual editar na lista.';

  @override
  String get role_agreement_reschedule_time_unknown =>
      'Não foi possível determinar o novo horário automaticamente. Selecione a data e a hora na próxima janela.';

  @override
  String get role_agreement_lookup_failed =>
      'Não foi possível carregar os compromissos. Tente novamente mais tarde.';

  @override
  String get mail_reward_limited_frame => 'Moldura de avatar exclusiva';

  @override
  String get mail_reward_limited_sticker => 'Figurinha exclusiva';

  @override
  String get character_public_intro_description =>
      'Exibido no cartão público do personagem. Escreva uma apresentação para os jogadores.';

  @override
  String get character_public_intro_hint =>
      'Apresente o histórico, a história do personagem e o que os jogadores devem saber…';

  @override
  String get desktop_chat_select_room => 'Escolha uma conversa!';

  @override
  String get world_new_story_failed =>
      'Não foi possível iniciar uma nova história. Tente novamente.';

  @override
  String creator_support_case_load_error(String error) {
    return 'Não foi possível carregar os chamados de criadores: $error';
  }

  @override
  String get legal_web_document_hint =>
      'Abra o documento oficial em uma nova aba para ler o conteúdo completo.';

  @override
  String get legal_web_open_document => 'Abrir documento oficial';

  @override
  String get sharedWorkUnavailable =>
      'Não foi possível abrir esta obra. Ela pode ter sido retirada de publicação ou pode haver um problema de conexão.';

  @override
  String get sharedWorkCopyLink => 'Copiar link';

  @override
  String get sharedWorkCopied => 'Link da obra copiado';

  @override
  String get sharedWorkCopyFailed => 'Não foi possível copiar o link';

  @override
  String get sharedWorkSignIn =>
      'Entre na sua conta para começar sua história!';

  @override
  String get sharedWorkEnterWorld => 'Entrar no mundo';

  @override
  String get statusMasterLabelText => 'Ativar barra de status';

  @override
  String get statusMasterDescriptionText =>
      'Inclui a barra de status personalizada do criador. A história continua mesmo quando ela está oculta.';

  @override
  String get worldModeSyncFailed =>
      'O modo foi salvo neste dispositivo, mas a sincronização entre dispositivos falhou. Reconecte-se e selecione-o novamente.';

  @override
  String get worldReplyUnconfirmed => 'Esta resposta ainda não foi confirmada.';

  @override
  String get worldReplyRetrySame =>
      'A nova resposta ainda não foi confirmada. Tente novamente a mesma solicitação para evitar cobranças duplicadas de Flores.';

  @override
  String get worldRoomMismatch =>
      'Os dados da sala não correspondem. O carregamento foi interrompido para evitar mostrar outra história. Tente novamente mais tarde.';

  @override
  String get worldResetWait =>
      'Aguarde o fim da resposta atual antes de redefinir a memória.';

  @override
  String get worldResetFailed =>
      'Não foi possível redefinir a memória. Tente novamente mais tarde.';

  @override
  String get worldStatusSaveFailed =>
      'Não foi possível salvar as configurações da barra de status. Tente novamente mais tarde.';

  @override
  String get worldProfileSynced =>
      'Seu perfil do mundo foi sincronizado e será usado na próxima conversa com a IA.';

  @override
  String get sharedWorkStoryBegins => 'Sua história começa aqui.';

  @override
  String get sharedWorkOpenApp => 'Abrir o app Lianlian Shiguang';

  @override
  String get sharedWorkAndroidHint =>
      'Abra a obra no app instalado ou instale-o pelo Google Play.';

  @override
  String get sharedWorkGooglePlay => 'Abrir Google Play';

  @override
  String get sharedWorkDownloadApp => 'Baixar o app Lianlian Shiguang';

  @override
  String get sharedWorkReadFailed =>
      'Não foi possível carregar a obra agora. Tente novamente mais tarde.';

  @override
  String get memoryRoomNotCreated =>
      'A sala de conversa ainda não foi criada. Não é possível carregar as memórias.';

  @override
  String get memoryRoomOwnerMismatch =>
      'A sala de conversa não corresponde ao jogador ou personagem atual. Não é possível carregar as memórias.';

  @override
  String get memoryProfileSyncing =>
      'Seu perfil Shiguang está sendo sincronizado. Volte à sala de conversa e abra esta página novamente.';

  @override
  String get memoryProfileNotBound =>
      'Nenhum perfil Shiguang está vinculado a esta sala. Não é possível verificar o escopo das memórias.';

  @override
  String get memoryProfileUnverified =>
      'Não foi possível verificar o perfil Shiguang atual. Volte à sala de conversa e selecione-o novamente.';

  @override
  String worldFeaturePreviewNotice(String feature) {
    return '$feature ainda não está conectado ao servidor. Esta é uma prévia da interface de conversa.';
  }

  @override
  String get worldSceneSendDraftFirst =>
      'Envie a mensagem que está digitando antes de iniciar uma cena.';

  @override
  String worldDialogueSegmentsDeleted(int count) {
    return 'Foram excluídos $count trechos de diálogo.';
  }

  @override
  String worldScreenshotContinued(String name) {
    return '$name (cont.)';
  }

  @override
  String get worldScreenshotNoDialogue => 'Não há diálogos para exportar.';

  @override
  String get worldScreenshotTooLong =>
      'O diálogo selecionado é muito longo. Selecione menos trechos e tente capturar a tela novamente.';

  @override
  String get worldScreenshotEncodeFailed =>
      'Falha ao codificar a captura de tela longa.';

  @override
  String worldScreenshotShareFailed(String error) {
    return 'Não foi possível compartilhar a captura de tela: $error';
  }

  @override
  String get creator_unique_players_v1 => 'Jogadores únicos';

  @override
  String get creator_unique_players_scope_v1 =>
      'Conta contas distintas com chats bem-sucedidos desde o início do registro, sem incluir o criador nem dados anteriores.';

  @override
  String get creator_scene_background_label =>
      'Contexto da história (opcional)';

  @override
  String get creator_scene_background_hint =>
      'Descreva a cronologia, antecedentes, eventos, relações e pistas desta cena.';

  @override
  String get creator_scene_background_note =>
      'Editável pelo criador e usado pela IA, sem exibição direta ao jogador. A história pode revelar detalhes; não insira dados pessoais reais ou confidenciais.';

  @override
  String get creator_scene_background_retry =>
      'Falha ao carregar o contexto. Tente novamente.';

  @override
  String get creator_scene_background_too_long => 'Máximo de 6.000 caracteres.';

  @override
  String get shiguang_guide_title => 'Guia Shiguang';

  @override
  String get shiguang_guide_view => 'Ver guia';

  @override
  String get shiguang_guide_skip => 'Pular';

  @override
  String get shiguang_guide_back => 'Voltar';

  @override
  String get shiguang_guide_next => 'Próximo';

  @override
  String get shiguang_guide_done => 'Concluir';

  @override
  String get shiguang_guide_library_intro =>
      'Escolha um recurso para rever o guia. Seu progresso será mantido.';

  @override
  String shiguang_guide_step_count(int count) {
    return '$count etapas';
  }

  @override
  String get shiguang_guide_notice_title => 'O guia Shiguang chegou!';

  @override
  String get shiguang_guide_notice_body =>
      'Veja os guias de cada recurso quando quiser nas configurações.';

  @override
  String get shiguang_guide_notice_dismiss => 'Entendi';

  @override
  String get shiguang_guide_notice_open => 'Abrir guia';

  @override
  String get shiguang_guide_topic_home => 'Início e exploração';

  @override
  String get shiguang_guide_topic_chat => 'Chat de personagens';

  @override
  String get shiguang_guide_topic_chatSettings =>
      'Configurações do chat e memória';

  @override
  String get shiguang_guide_topic_world => 'Mundo aberto';

  @override
  String get shiguang_guide_topic_agreement => 'Compromissos Shiguang';

  @override
  String get shiguang_guide_topic_affection => 'Afinidade';

  @override
  String get shiguang_guide_topic_moments => 'Mural de momentos';

  @override
  String get shiguang_guide_topic_event => 'Eventos';

  @override
  String get shiguang_guide_topic_shop => 'Loja do evento';

  @override
  String get shiguang_guide_topic_character => 'Criação de personagens';

  @override
  String get shiguang_guide_topic_worldCreate => 'Criação de mundos';

  @override
  String get shiguang_guide_topic_profile => 'Perfil e coleções';

  @override
  String get shiguang_guide_step_1_title => 'Encontre um personagem';

  @override
  String get shiguang_guide_step_1_body =>
      'Explore recomendações e encontros, pesquise ou salve obras. Mundos abertos têm universo e elenco próprios.';

  @override
  String get shiguang_guide_step_2_title => 'Flores diárias e avisos';

  @override
  String get shiguang_guide_step_2_body =>
      'Confira tarefas diárias, recompensas de login e caixa de mensagens. Eventos e anúncios podem ter novidades por tempo limitado.';

  @override
  String get shiguang_guide_step_3_title => 'Trocar modo de chat';

  @override
  String get shiguang_guide_step_3_body =>
      'Toque na seta ao lado do modo para alternar Chat, História, Imersivo e Ressonância. Confira o custo no menu.';

  @override
  String get shiguang_guide_step_4_title => 'Regenerar ou continuar';

  @override
  String get shiguang_guide_step_4_body =>
      'Regenerar reescreve a última resposta da IA; Continuar avança a história. Confira custos e usos gratuitos antes de agir.';

  @override
  String get shiguang_guide_step_5_title => 'Gerenciar mensagens';

  @override
  String get shiguang_guide_step_5_body =>
      'Pressione uma mensagem ou abra o menu web para editar, excluir ou compartilhar. Excluir pode afetar a história.';

  @override
  String get shiguang_guide_step_6_title => 'Mais ferramentas de chat';

  @override
  String get shiguang_guide_step_6_body =>
      'O menu superior direito e as ferramentas de entrada incluem histórico, memória, perfil do jogador e status. Reveja os guias nas configurações.';

  @override
  String get shiguang_guide_step_7_title => 'Seu perfil de jogador';

  @override
  String get shiguang_guide_step_7_body =>
      'Escolha um perfil nas ferramentas de chat para definir nome, identidade e detalhes. Cada sala pode usar configurações diferentes.';

  @override
  String get shiguang_guide_step_8_title => 'Status e memória';

  @override
  String get shiguang_guide_step_8_body =>
      'Ative os campos de status desejados. Os do criador dependem da obra. Memórias e resumos ajudam na continuidade, mas a IA pode errar.';

  @override
  String get shiguang_guide_step_9_title => 'Quatro modos do mundo';

  @override
  String get shiguang_guide_step_9_body =>
      'Use a seta superior para alternar História, Imersão, Ressonância e Interação. Confira os custos no menu.';

  @override
  String get shiguang_guide_step_10_title => 'Interagir com o elenco';

  @override
  String get shiguang_guide_step_10_body =>
      'Interaja com protagonistas e NPCs conforme as regras do mundo. Indique com quem fala e para onde vai para manter a continuidade.';

  @override
  String get shiguang_guide_step_11_title => 'Tempo e status da história';

  @override
  String get shiguang_guide_step_11_body =>
      'Use descrições claras, como «na manhã seguinte». O criador pode definir status; informe inconsistências com o contexto.';

  @override
  String get shiguang_guide_step_12_title => 'Memória e conversas do mundo';

  @override
  String get shiguang_guide_step_12_body =>
      'O menu superior direito contém resumos, relações, memórias e histórico. Regenerar e Continuar ficam perto da entrada.';

  @override
  String get shiguang_guide_step_13_title => 'Compromissos Shiguang';

  @override
  String get shiguang_guide_step_13_body =>
      'Em personagens e modos compatíveis, agende chamadas ou pedidos do cotidiano. Confirme horário e detalhes na tela.';

  @override
  String get shiguang_guide_step_14_title => 'Chamadas e notificações';

  @override
  String get shiguang_guide_step_14_body =>
      'Verifique permissões de chamadas e notificações. A disponibilidade depende do dispositivo, sistema e personagem. Consulte o histórico de chamadas perdidas.';

  @override
  String get shiguang_guide_step_15_title =>
      'Afinidade e recompensas exclusivas';

  @override
  String get shiguang_guide_step_15_body =>
      'Veja a afinidade no topo do chat. Interações e configurações podem desbloquear imagens exclusivas, disponíveis no menu do personagem.';

  @override
  String get shiguang_guide_step_16_title => 'Mural de momentos';

  @override
  String get shiguang_guide_step_16_body =>
      'Explore conversas públicas e publicações dos personagens. Pesquise, salve e interaja pelas opções disponíveis.';

  @override
  String get shiguang_guide_step_17_title => 'Confira antes de compartilhar';

  @override
  String get shiguang_guide_step_17_body =>
      'Revise mensagens selecionadas e visibilidade antes de publicar. Evite compartilhar dados pessoais ou mensagens privadas.';

  @override
  String get shiguang_guide_step_18_title => 'Datas do evento';

  @override
  String get shiguang_guide_step_18_body =>
      'Confira período e regras. Os prazos das tarefas e trocas podem ser diferentes; siga o anúncio do evento.';

  @override
  String get shiguang_guide_step_19_title => 'Login e tarefas';

  @override
  String get shiguang_guide_step_19_body =>
      'Quando houver registro diário ou tarefas, cumpra os requisitos e resgate as recompensas. Reinícios e ações válidas seguem as regras do evento.';

  @override
  String get shiguang_guide_step_20_title => 'Moeda e loja do evento';

  @override
  String get shiguang_guide_step_20_body =>
      'A moeda do evento pode ser diferente das flores comuns. Se houver loja, confira preços e limites de troca.';

  @override
  String get shiguang_guide_step_21_title => 'Trocar itens exclusivos';

  @override
  String get shiguang_guide_step_21_body =>
      'Confira saldo, preço, limite e prazo antes de confirmar. O uso do item depende do tipo.';

  @override
  String get shiguang_guide_step_22_title => 'Criar um personagem';

  @override
  String get shiguang_guide_step_22_body =>
      'Defina dados básicos, personalidade, passado, abertura e primeira fala. Configurações claras ajudam a manter a coerência.';

  @override
  String get shiguang_guide_step_23_title => 'Personalizar respostas';

  @override
  String get shiguang_guide_step_23_body =>
      'Defina campos fixos de status e condições de exibição. Pensamentos de vários personagens podem usar uma linha por pessoa ou formato próprio.';

  @override
  String get shiguang_guide_step_24_title => 'Testar antes de publicar';

  @override
  String get shiguang_guide_step_24_body =>
      'Teste o diálogo, estilo e configurações antes de salvar ou publicar. Publique somente obras e recursos originais sobre os quais tenha direitos.';

  @override
  String get shiguang_guide_step_25_title => 'Definir regras do mundo';

  @override
  String get shiguang_guide_step_25_body =>
      'Descreva época, regras e contexto da história. A apresentação pública e as configurações completas têm funções diferentes.';

  @override
  String get shiguang_guide_step_26_title => 'Personagens e NPCs';

  @override
  String get shiguang_guide_step_26_body =>
      'Crie protagonistas e NPCs na aba de personagens. Especifique nomes, personalidades e relações para evitar confusão.';

  @override
  String get shiguang_guide_step_27_title => 'História, segredos e status';

  @override
  String get shiguang_guide_step_27_body =>
      'Defina abertura, primeira fala, status e capítulos secretos. Não inclua segredos condicionais na descrição pública. Verifique conteúdo e visibilidade.';

  @override
  String get shiguang_guide_step_28_title => 'Decoração e coleções';

  @override
  String get shiguang_guide_step_28_body =>
      'Gerencie perfil, temas e decorações obtidas nas configurações e no perfil. Fundos de chat e coleções têm entradas próprias.';

  @override
  String get shiguang_guide_step_29_title => 'Rever os guias';

  @override
  String get shiguang_guide_step_29_body =>
      'Configurações → Guia Shiguang permite rever qualquer guia sem apagar o progresso.';

  @override
  String get shiguang_guide_choose_chat =>
      'Escolha um personagem e abra a conversa para continuar o guia.';

  @override
  String get shiguang_guide_choose_world =>
      'Escolha um mundo e entre na história para continuar o guia.';

  @override
  String get shiguang_guide_choose_event =>
      'Abra um evento disponível na página inicial. Se não houver nenhum, tente novamente quando um evento começar.';
}
