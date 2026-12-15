// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get changeTheme => 'Ganti Warna Tema';

  @override
  String get feedback => 'Umpan Balik dan Saran';

  @override
  String get changeLanguage => 'Ganti Bahasa';

  @override
  String get allFriendsTitle => 'Semua Teman';

  @override
  String get noFriendsMessage => 'Anda belum memiliki teman apa pun.';

  @override
  String get unknownCharacter => 'Karakter tidak dikenal';

  @override
  String errorLoadingFriends(String error) {
    return 'Terjadi kesalahan saat memuat daftar teman: $error';
  }

  @override
  String get tagGentle => 'Lembut';

  @override
  String get tagCheerful => 'Ceria';

  @override
  String get tagLively => 'Hidup';

  @override
  String get tagMischievous => 'Nakal';

  @override
  String get tagRichYoungLady => 'Nona Muda';

  @override
  String get tagRichYoungMaster => 'Tuan Muda';

  @override
  String get tagWealthyFamily => 'Keluarga Kaya';

  @override
  String get tagScheming => 'Licik';

  @override
  String get tagPossessive => 'Posesif';

  @override
  String get tagParanoid => 'Paranoid';

  @override
  String get tagPersistent => 'Gigih';

  @override
  String get tagUncle => 'Paman';

  @override
  String get tagAuntie => 'Bibi';

  @override
  String get tagSeniorSister => 'Kakak Kelas (Perempuan)';

  @override
  String get tagJuniorBrother => 'Adik Kelas (Laki-laki)';

  @override
  String get tagHandsome => 'Tampan';

  @override
  String get tagStunning => 'Sangat Cantik';

  @override
  String get tagContrast => 'Kontras';

  @override
  String get tagFlirty => 'Menggoda';

  @override
  String get tagAgeGap => 'Perbedaan Usia';

  @override
  String get userNotFoundError => 'Pengguna tidak ditemukan';

  @override
  String get imageDataMismatchError =>
      'Data gambar tidak konsisten, silakan pilih gambar lagi.';

  @override
  String get createCharacterTitle => 'Buat Karakter';

  @override
  String get charAlbumTitle =>
      'Album Karakter (Gambar pertama adalah avatar utama)';

  @override
  String get charNameLabel => 'Nama Karakter:';

  @override
  String get charDescSection => 'Deskripsi Karakter:';

  @override
  String get charAgeLabel => 'Usia:';

  @override
  String get charJobLabel => 'Pekerjaan:';

  @override
  String get charBirthdayLabel => 'Tanggal Lahir:(MMDD)';

  @override
  String get charGenderLabel => 'Jenis Kelamin ';

  @override
  String get genderNotSelected => 'Belum Dipilih';

  @override
  String get genderMale => 'Laki-laki';

  @override
  String get genderFemale => 'Perempuan';

  @override
  String get genderOther => 'Lainnya';

  @override
  String get charHeightLabel => 'Tinggi:(cm)';

  @override
  String get charAppearanceLabel => 'Deskripsi Penampilan:';

  @override
  String get charPersonalityTagsSection => 'Tag Kepribadian';

  @override
  String get charOtherPersonalityTagsHint => 'Tag kepribadian lainnya...';

  @override
  String get otherSectionTitle => 'Lainnya';

  @override
  String get charLikesLabel =>
      'Hal yang disukai:(contoh: kue stroberi, kucing, hari hujan)';

  @override
  String get charDislikesLabel =>
      'Hal yang tidak disukai:(contoh: pare, tempat yang bising)';

  @override
  String get charSecretsLabel =>
      'Rahasia kecil yang tidak diketahui: (contoh: sebenarnya buta arah)';

  @override
  String get charMannerismsSection => 'Tingkah laku';

  @override
  String get charToneLabel =>
      'Nada dan gaya bicara: (contoh: dingin kepada orang asing)';

  @override
  String get charDialogueExampleLabel =>
      'Contoh dialog: (Pemain: Kamu baik sekali! Karakter: ...Oh.)';

  @override
  String get charBackgroundSection => 'Latar Belakang Karakter:';

  @override
  String get charBackgroundHint =>
      'Masukkan cerita latar belakang karakter (maksimal 2500 kata)';

  @override
  String get charStoryStartSection => 'Awal Cerita:';

  @override
  String get charStoryStartHint =>
      'Masukkan plot cerita karakter (maksimal 2500 kata)';

  @override
  String get charStorySummaryLabel =>
      'Ringkasan Cerita (maksimal 50 kata, akan ditampilkan di kartu pertemuan)';

  @override
  String get charExtraInfoSection => 'Informasi Tambahan Karakter:';

  @override
  String get charExtraInfoHint => 'Masukkan konten tambahan...';

  @override
  String get charPublicToggleLabel =>
      'Apakah akan dipublikasikan agar pemain lain bisa memainkannya?';

  @override
  String get yes => 'Ya';

  @override
  String get no => 'Tidak';

  @override
  String get createButton => 'Buat';

  @override
  String get saveButton => 'Simpan';

  @override
  String get cancelButton => 'Batal';

  @override
  String get exitCreationTitle =>
      'Anda akan keluar dari layar pembuatan karakter';

  @override
  String get saveDraftPrompt => 'Perlu disimpan sebagai draf?';

  @override
  String get draftNeeded => 'Ya';

  @override
  String get draftNotNeeded => 'Tidak';

  @override
  String get editExtraInfoTitle => 'Edit Konten Tambahan';

  @override
  String get nameAndAvatarError =>
      'Silakan isi nama karakter dan unggah setidaknya satu avatar!';

  @override
  String get savingStatus => 'Sedang menyimpan...';

  @override
  String get uploadingImagesStatus => 'Sedang mengunggah gambar...';

  @override
  String get maxImagesError => 'Hanya dapat mengunggah maksimal 10 gambar.';

  @override
  String get uploadingImagesStatusShort => 'Sedang memproses gambar...';

  @override
  String get savingCharacterData => 'Sedang menyimpan data karakter...';

  @override
  String characterCreatedSuccess(String charName) {
    return 'Karakter \"$charName\" berhasil dibuat!';
  }

  @override
  String get uploadImageTimeoutError =>
      'Gagal membuat karakter: Waktu unggah gambar habis, mohon periksa koneksi internet Anda.';

  @override
  String createCharacterGenericError(String error) {
    return 'Gagal membuat karakter: $error';
  }

  @override
  String get settingsSectionAppearance => 'Penampilan dan Konten';

  @override
  String get settingsSectionAccount => 'Manajemen Akun dan Konten';

  @override
  String get settingsSectionAbout => 'Tentang Kami';

  @override
  String get accountManagement => 'Manajemen Akun';

  @override
  String get userId => 'ID:';

  @override
  String get authMethodGoogle => 'Google';

  @override
  String get authMethodUnknown => 'Tidak Diketahui';

  @override
  String get userIdCopied => 'ID Pengguna telah disalin ke papan klip';

  @override
  String get characterManagement => 'Manajemen Karakter';

  @override
  String get viewBlockedCharacters => 'Lihat Karakter yang Diblokir';

  @override
  String get privacyPolicy => 'Kebijakan Privasi';

  @override
  String get termsOfService => 'Ketentuan Layanan';

  @override
  String get logoutButton => 'Keluar';

  @override
  String get logoutDialogTitle => 'Anda yakin ingin keluar?(´;ω;`)';

  @override
  String get logoutDialogActionCancel => 'Saya salah tekan';

  @override
  String get logoutDialogActionConfirm => 'Konfirmasi';

  @override
  String get logoutSuccessSnackbar =>
      'Baik! Saya akan menunggu Anda kembali(´∀` )';

  @override
  String get deleteAccountButton => 'Hapus Akun';

  @override
  String get deleteAccountDialogTitle =>
      'Anda yakin ingin menghapus akun ini?இдஇ';

  @override
  String get deleteAccountDialogContent =>
      'Tindakan ini tidak dapat dibatalkan, semua data akan dihapus secara permanen!';

  @override
  String get deleteAccountDialogActionCancel =>
      'Tidak, saya tidak ingin menghapus';

  @override
  String get deleteAccountDialogActionConfirm => 'Konfirmasi';

  @override
  String get deleteAccountSuccessSnackbar => 'Akun berhasil dihapus.';

  @override
  String get appDisclaimer =>
      'Karakter dan adegan dalam game ini sepenuhnya fiktif, mohon tidak membawanya ke dalam dunia nyata!';

  @override
  String appVersion(String version) {
    return 'Versi Aplikasi: $version';
  }

  @override
  String get dialogTitleHint => 'Petunjuk';

  @override
  String get completeProfilePrompt =>
      'Silakan edit profil Anda untuk melengkapi informasi Anda terlebih dahulu!';

  @override
  String get goToEdit => 'Pergi ke Edit';

  @override
  String get later => 'Nanti';

  @override
  String chattingWith(String friendName) {
    return 'Mengobrol dengan $friendName';
  }

  @override
  String chatContentWith(String friendName) {
    return 'Isi obrolan dengan $friendName';
  }

  @override
  String get chatInputHint => 'Masukkan pesan...';

  @override
  String get characterNotFoundError => 'Data karakter tidak ditemukan';

  @override
  String errorLoadingCharacterDetails(String errorDetails) {
    return 'Gagal memuat detail karakter: $errorDetails';
  }

  @override
  String get charInitialRelationshipLabel => 'Hubungan awal';

  @override
  String get relationship_childhood_friend => 'Teman masa kecil';

  @override
  String get relationship_senior_junior => 'Kakak/adik kelas';

  @override
  String get relationship_bickering_couple => 'Pasangan yang suka bertengkar';

  @override
  String get relationship_colleagues => 'Rekan kerja';

  @override
  String get relationship_other => 'Lainnya (silakan masukkan secara manual)';

  @override
  String get chatModeDaily => 'Mode Harian';

  @override
  String get chatModeStory => 'Mode Cerita';

  @override
  String get chatModeImmersive => 'Mode Imersif';

  @override
  String get chatModeGemini => 'Pendamping Hidup';

  @override
  String get announcement_new => 'Pengumuman Baru';

  @override
  String get mail_notification =>
      'Surat Waktu baru telah tiba! Segera periksa Gulungan Perkamen!';

  @override
  String get customer_service_reply => 'Balasan Layanan Pelanggan';

  @override
  String get system_announcement => 'Pengumuman Sistem';

  @override
  String get empty_announcement => 'Saat ini tidak ada pengumuman.';

  @override
  String get untitled => 'Tanpa Judul';

  @override
  String get no_content => 'Tidak Ada Konten';

  @override
  String get privacy_policy_title => 'Kebijakan Privasi Lianlian Shiguang';

  @override
  String get privacy_policy_date => 'Pembaruan Terakhir: 10 April 2026';

  @override
  String get privacy_policy_body =>
      'Kebijakan Privasi \"Lianlian Shiguang\"\nTerakhir Diperbarui: 10 April 2026\n\nSelamat datang di \"Lianlian Shiguang\" (selanjutnya disebut \"Layanan\"). Kami sangat menghargai privasi Anda. Kebijakan ini menjelaskan bagaimana kami mengumpulkan, menggunakan, dan melindungi informasi pribadi Anda.\n\n1. Informasi Akun:\nLogin Pihak Ketiga: Saat login melalui Google, Facebook, atau Apple, kami mengumpulkan Firebase UID, email, dan nama panggilan publik Anda.\nRegistrasi Email: Jika menggunakan email, kami mengumpulkan alamat email Anda. Kata sandi dikelola dan disimpan melalui enkripsi Firebase; tim pengembang tidak dapat melihat kata sandi asli Anda.\n\nData Interaksi: Agar karakter AI memiliki memori berkelanjutan, kami menyimpan riwayat percakapan Anda dengan AI dan konten yang Anda tulis untuk karakter dalam game.\n\nInformasi Perangkat: Termasuk model perangkat, versi sistem operasi, dan pengenal unik perangkat untuk optimasi sistem.\n\n2. Penggunaan Informasi:\nOptimalisasi AI: Menggunakan riwayat percakapan untuk meningkatkan kualitas respons dan konsistensi kepribadian AI.\nOperasi Layanan: Digunakan untuk memproses pengisian poin, catatan konsumsi, dan verifikasi identitas.\nKeamanan: Memantau perilaku berbahaya untuk melindungi server.\n\n3. Kerja Sama Teknis Pihak Ketiga:\nLayanan ini didukung oleh: Google Cloud / Firebase (Penyimpanan & Autentikasi), OpenRouter / xAI / Meta (Logika AI).\nCatatan: Kami tidak menjual riwayat percakapan asli Anda kepada pengiklan.\n\n4. Penyimpanan & Penghapusan Data:\nData disimpan dengan aman di server cloud. Anda dapat menghubungi kami kapan saja untuk meminta penghapusan permanen akun dan semua data terkait.';

  @override
  String get terms_title => 'Syarat Penggunaan';

  @override
  String get terms_date => 'Pembaruan Terakhir: 10 April 2026';

  @override
  String get terms_body =>
      'Ketentuan Layanan \"Lianlian Shiguang\"\nTerakhir Diperbarui: 10 April 2026\n\nHarap baca ketentuan berikut dengan saksama sebelum menggunakan Layanan. Dengan menggunakan Layanan, Anda setuju dengan hal berikut:\n\n1. Sifat Layanan & Penyangkalan:\nInteraksi Non-Manusia: Semua respons karakter dihasilkan oleh AI (Generative AI). Pernyataan karakter tidak mewakili posisi pengembang.\nRisiko Narasi: AI dapat menghasilkan konten fiktif atau tidak akurat. Pengguna harus mampu membedakan fiksi dan realitas.\n\n2. Poin Virtual & Pembayaran:\nSifat Poin: Poin adalah barang virtual. Setelah dikonsumsi (seperti masuk ke cerita, mode imersif, hadiah, panggilan suara), poin tidak dapat dikembalikan.\nBiaya: Standar konsumsi poin ditetapkan berdasarkan biaya komputasi AI.\n\n3. Kode Etik Pengguna:\nDilarang menggunakan AI untuk menghasilkan konten kekerasan ekstrem, panduan kriminal, atau melanggar hukum.\n\n4. Hak Kekayaan Intelektual:\nKonten Orisinal: Nama karakter (seperti Cheng An), latar belakang, dan naskah adalah milik \"Tim Pengembang Lianlian Shiguang\".\nKonten Hasil AI: Beberapa gambar dihasilkan oleh alat AI (seperti Niji.journey) dengan lisensi komersial yang sah.\n\n5. Penghentian Layanan:\nPelanggaran ketentuan dapat menyebabkan penangguhan akun tanpa pemberitahuan sebelumnya.';

  @override
  String get login_required => 'Silakan login terlebih dahulu';

  @override
  String get cloud_character_mgmt => 'Manajemen Karakter Cloud';

  @override
  String get connection_error => 'Kesalahan Koneksi';

  @override
  String get no_characters_met => 'Anda belum bertemu karakter apa pun!';

  @override
  String get status_paused => 'Status: Kontak Ditangguhkan';

  @override
  String get status_in_progress => 'Status: Dalam Proses';

  @override
  String get unblock => 'Buka Blokir';

  @override
  String get block => 'Blokir';

  @override
  String get confirm_block_title => 'Konfirmasi Blokir?';

  @override
  String block_warning_msg(String charName) {
    return 'Setelah diblokir, Anda untuk sementara tidak akan menerima pesan dari $charName.';
  }

  @override
  String get think_again => 'Pikirkan Lagi';

  @override
  String get confirm_block_btn => 'Konfirmasi Blokir';

  @override
  String get no_char_info => 'Belum ada informasi detail untuk karakter ini...';

  @override
  String get private_mailbox => 'Kotak Surat Pribadi';

  @override
  String get user_info_not_found => 'Informasi pengguna tidak ditemukan';

  @override
  String get load_failed => 'Gagal memuat, silakan coba lagi';

  @override
  String get empty_mailbox => 'Kotak surat saat ini kosong~';

  @override
  String get system_notification => 'Notifikasi Sistem';

  @override
  String get interaction_records => 'Catatan Interaksi';

  @override
  String get liked_content => 'Konten yang Disukai';

  @override
  String get my_favorites => 'Favorit Saya';

  @override
  String get login_to_view_records => 'Silakan login untuk melihat catatan';

  @override
  String get no_likes_yet => 'Anda belum menyukai postingan apa pun!';

  @override
  String get empty_favorites => 'Folder favorit kosong, yuk jelajahi Lobi!';

  @override
  String get theme_sakura_pink => 'Sakura Pink';

  @override
  String get theme_ocean_blue => 'Biru Laut';

  @override
  String get theme_sunset_orange => 'Oren Senja';

  @override
  String get theme_mint_forest => 'Hutan Mint';

  @override
  String get theme_midnight => 'Mode Malam';

  @override
  String get change_atmosphere => 'Ubah Suasana';

  @override
  String get custom_color => 'Warna Kustom';

  @override
  String get custom_color_desc => 'Racik warna suasana eksklusif Anda';

  @override
  String get cancel => 'Batal';

  @override
  String get confirm => 'Konfirmasi';

  @override
  String get confirm_delete_title => 'Konfirmasi Hapus';

  @override
  String get confirm_delete_memory_msg =>
      'Apakah Anda yakin ingin dia melupakan ini? Tindakan ini tidak dapat dibatalkan.';

  @override
  String get delete_btn => 'Hapus';

  @override
  String get memory_erased_msg => 'Ingatan ini telah dihapus.';

  @override
  String get delete_failed_msg => 'Gagal menghapus';

  @override
  String get edit_memory_title => 'Edit Kenangan';

  @override
  String get modify_memory_hint => 'Ubah ingatan ini...';

  @override
  String get memory_re_recorded_msg => 'Ingatan berhasil direkam ulang';

  @override
  String get update_failed_msg => 'Gagal memperbarui';

  @override
  String get update_favorite_failed_msg => 'Gagal memperbarui status favorit';

  @override
  String char_notebook_title(String charName) {
    return 'Buku Catatan $charName';
  }

  @override
  String get error_loading_memory => 'Terjadi kesalahan saat memuat ingatan';

  @override
  String get empty_notebook_msg =>
      'Buku catatan kosong...\nAyo mengobrol agar dia bisa menuliskan semuanya tentang Anda!';

  @override
  String get date_format_text => 'd MMM yyyy';

  @override
  String get remove_special_focus => 'Hapus Fokus Khusus';

  @override
  String get mark_special_focus => 'Tandai sebagai Fokus Khusus';

  @override
  String get edit_btn => 'Edit';

  @override
  String get load_gallery_failed => 'Gagal memuat galeri';

  @override
  String get traditional_chinese => 'Tionghoa Tradisional';

  @override
  String get all => 'Semua';

  @override
  String get official_recommendation => 'Rekomendasi Resmi';

  @override
  String get my_exclusive => 'Eksklusif Saya';

  @override
  String encounter_count(int count) {
    return '$count Pertemuan';
  }

  @override
  String get official => 'Resmi';

  @override
  String get private => 'Pribadi';

  @override
  String get first_encounter => 'Pertemuan Pertama';

  @override
  String char_exclusive_memory(String charName) {
    return 'Kenangan Eksklusif $charName';
  }

  @override
  String affection_required_to_unlock(int affectionLevel) {
    return 'Kasih sayang harus mencapai $affectionLevel untuk membuka kenangan ini!';
  }

  @override
  String get affection => 'Kasih Sayang';

  @override
  String get unlock => 'Buka Kunci';

  @override
  String get change_chat_bg => 'Ubah Latar Obrolan';

  @override
  String confirm_change_chat_bg(String cgDesc, String charName) {
    return 'Jadikan \"$cgDesc\" sebagai latar obrolan dengan $charName?';
  }

  @override
  String bg_changed_to(String cgDesc) {
    return 'Latar diubah menjadi \"$cgDesc\"';
  }

  @override
  String get confirm_change => 'Konfirmasi';

  @override
  String get empty_treasure_box =>
      'Kotak harta karun kosong...\nAyo mengobrol untuk menemukan kejutan tersembunyi!';

  @override
  String get unknown_story => 'Cerita Tidak Diketahui';

  @override
  String get open_this_memory => 'Buka kenangan ini';

  @override
  String get open_exclusive_story => 'Buka cerita eksklusif';

  @override
  String confirm_use_egg(String eggTitle) {
    return 'Alami \"$eggTitle\" sekarang?\n\n(Item ini habis pakai dan akan otomatis masuk ke cerita)';
  }

  @override
  String get wait_a_bit => 'Tunggu sebentar';

  @override
  String guiding_into_story(String eggTitle) {
    return 'Mengarahkan ke cerita...';
  }

  @override
  String get use_now => 'Gunakan Sekarang';

  @override
  String playback_failed_status(String statusCode) {
    return 'Pemutaran gagal, kode status: $statusCode';
  }

  @override
  String get playback_error => 'Terjadi kesalahan pemutaran';

  @override
  String get unknown_contact => 'Kontak Tidak Dikenal';

  @override
  String call_memory_with(String charName) {
    return 'Kenangan Panggilan dengan $charName';
  }

  @override
  String unlock_affection_requirement(int affection) {
    return 'Terbuka pada tingkat afeksi $affection';
  }

  @override
  String get no_call_record =>
      'Sepertinya tidak ada catatan percakapan untuk panggilan ini...';

  @override
  String get me => 'Saya';

  @override
  String get playing => 'Memutar...';

  @override
  String get listen => 'Dengarkan';

  @override
  String get no_exclusive_voice =>
      'Karakter ini belum memiliki suara eksklusif!';

  @override
  String get voice_download_success =>
      'Data suara berhasil diunduh, bersiap untuk memutar...';

  @override
  String get onboarding_invitation => '— Undangan Waktu —';

  @override
  String get onboarding_welcome => 'Selamat datang di Lian Lian Shi Guang';

  @override
  String get onboarding_quote =>
      '\"Setiap pertemuan adalah reuni setelah perpisahan yang panjang.\"';

  @override
  String get onboarding_gift_title => 'Hadiah Pertemuan Pertama: 50 Bunga';

  @override
  String get onboarding_gift_subtitle =>
      'Bunga-bunga ini akan menemani Anda memulai kisah bersamanya.';

  @override
  String get onboarding_start_button => 'Mulai Perjalanan Waktu Anda';

  @override
  String get onboarding_more_info => 'Pelajari lebih lanjut tentang kisah ini';

  @override
  String get legal_agreement_prefix => 'Dengan melanjutkan, Anda menyetujui';

  @override
  String get legal_terms_button => 'Ketentuan Layanan';

  @override
  String get legal_and => ' dan ';

  @override
  String get legal_privacy_button => 'Kebijakan Privasi';

  @override
  String get call_memory_title => 'Kenangan Panggilan';

  @override
  String get please_login_first => 'Silakan masuk terlebih dahulu';

  @override
  String get no_call_memories =>
      'Belum ada kenangan panggilan yang disimpan.\nMaksimal 10 catatan yang dapat disimpan.';

  @override
  String call_with_name(String name) {
    return 'Panggilan dengan $name';
  }

  @override
  String call_duration(String time) {
    return 'Durasi: $time';
  }

  @override
  String get delete_call_title => 'Hapus Catatan';

  @override
  String delete_call_confirm(String name) {
    return 'Apakah Anda yakin ingin menghapus kenangan ini dengan $name?\n(Tindakan ini tidak dapat dibatalkan)';
  }

  @override
  String get keep_it => 'Simpan saja';

  @override
  String get confirm_delete => 'Hapus';

  @override
  String get press_mic_to_speak => 'Tekan mikrofon untuk mulai berbicara...';

  @override
  String get call_ended => 'Panggilan berakhir';

  @override
  String character_thinking(String name) {
    return '($name sedang berpikir...)';
  }

  @override
  String character_picking_up(String name) {
    return '($name sedang mengangkat telepon...)';
  }

  @override
  String get call_interrupted_login =>
      '(Panggilan terputus) Silakan masuk terlebih dahulu...';

  @override
  String get silence => '(Hening)';

  @override
  String get bad_signal => '(Sinyal buruk...)';

  @override
  String get static_noise => '(Derau statis)... tidak terdengar jelas...';

  @override
  String get type_message_hint => 'Ketik pesan...';

  @override
  String get draft_saved_success =>
      'Draf berhasil disimpan dengan aman di Studio Rahasia!';

  @override
  String get draft_save_failed => 'Gagal menyimpan, silakan coba lagi nanti';

  @override
  String get draft_save_title => 'Simpan draf?';

  @override
  String get draft_save_content =>
      'Karya Anda belum dipublikasikan, ingin menyimpannya di Studio Rahasia terlebih dahulu?';

  @override
  String get not_save => 'Jangan simpan';

  @override
  String get save_draft => 'Simpan draf';

  @override
  String confirm_delete_char_content(String name) {
    return 'Apakah Anda yakin ingin menghapus karakter \"$name\"?\n\nTindakan ini tidak dapat dibatalkan!';
  }

  @override
  String get char_deleted => 'Karakter telah dihapus';

  @override
  String get ok_button => 'Oke!';

  @override
  String get cannot_save_title => 'Tidak dapat menyimpan';

  @override
  String get cannot_save_content =>
      'Harap isi nama karakter dan unggah setidaknya satu avatar!';

  @override
  String get word_count_exceeded => 'Jumlah kata melebihi batas';

  @override
  String word_count_error_detail(String field, int limit) {
    return '\"$field\" telah melebihi $limit kata, harap kurangi sebelum menyimpan.';
  }

  @override
  String get content_missing => 'Konten tidak lengkap';

  @override
  String get content_missing_personality =>
      'Harap isi \"Kepribadian Detail\"! Tulis minimal 10 kata.';

  @override
  String get content_missing_bg =>
      '\"Perkenalan Karakter\" terlalu pendek! Tulis minimal 20 kata untuk menjelaskan latar belakang.';

  @override
  String get content_missing_tone =>
      'Harap atur \"Nada dan Kebiasaan\", agar karakter tidak keluar dari kepribadian (OOC)!';

  @override
  String get user_not_found => 'Kesalahan: Pengguna tidak ditemukan';

  @override
  String char_saved_success(String name, String action) {
    return 'Karakter \"$name\" telah berhasil $action!';
  }

  @override
  String save_error_detail(String error) {
    return 'Gagal menyimpan: $error';
  }

  @override
  String get easter_egg_add_title => 'Tambah Easter Egg Tersembunyi';

  @override
  String get easter_egg_edit_title => 'Edit Easter Egg';

  @override
  String get keyword_label => 'Kata Kunci Pemicu (Wajib)';

  @override
  String get keyword_hint => 'Contoh: pergi ke taman hiburan, kue stroberi';

  @override
  String get egg_title_label => 'Judul Easter Egg (Untuk dilihat pemain)';

  @override
  String get egg_title_hint => 'Contoh: Kencan Akhir Pekan';

  @override
  String get egg_teaser_label => 'Cuplikan Singkat (Untuk dilihat pemain)';

  @override
  String get egg_teaser_hint =>
      'Gambarkan awal dari kejadian yang akan datang...';

  @override
  String get egg_scene_label => 'Pergantian Adegan Paksa (Opsional)';

  @override
  String get egg_scene_hint => 'Contoh: Taman Hiburan, Rumah Hantu';

  @override
  String get egg_prompt_label => 'Instruksi Skenario';

  @override
  String get egg_prompt_hint =>
      'Bagaimana menjalankan alur cerita ini.\n(Sistem: Adegan berpindah ke taman hiburan, karakter melihat (Nama Pemain) dan tersenyum...)';

  @override
  String get confirm_button => 'Konfirmasi';

  @override
  String get keyword_empty_error => 'Kata kunci tidak boleh kosong';

  @override
  String get voice_custom_title => 'Kustomisasi Suara Eksklusif';

  @override
  String get voice_custom_hint =>
      'Contoh: CEO dingin dan berwibawa, pemuda lembut...';

  @override
  String get voice_generate_start => 'Mulai menghasilkan';

  @override
  String get voice_bind_first =>
      'Silakan pilih dan \"Hubungkan\" suara eksklusif terlebih dahulu!';

  @override
  String get voice_test_failed =>
      'Gagal mendengar: Silakan klik \"Aku memilihmu!\" untuk menghubungkan suara secara resmi sebelum melakukan penyesuaian!';

  @override
  String voice_name_default(String name) {
    return 'Suara Eksklusif $name';
  }

  @override
  String get voice_description_default =>
      'Ini adalah suara unik yang dibuat untuk karakter eksklusif di \"Lian Lian Shi Guang\", dipilih dan dihasilkan oleh pemain.';

  @override
  String get voice_bind_failed =>
      'Gagal menghubungkan suara, silakan periksa kuota API atau status jaringan';

  @override
  String voice_bind_success(String name) {
    return 'Suara jiwa \"$name\" telah resmi terhubung!';
  }

  @override
  String get voice_bind_success_draft =>
      'Suara berhasil terhubung! Sekarang Anda dapat menggeser slider untuk menguji emosi!';

  @override
  String sync_failed(String error) {
    return 'Sinkronisasi gagal, periksa jaringan: $error';
  }

  @override
  String edit_character_title(String name) {
    return 'Edit $name';
  }

  @override
  String get test_mode_tooltip => 'Tes Fungsi Lengkap';

  @override
  String get test_mode_notice =>
      'Mode tes akan memotong poin sesuai harga asli setiap mode, dan tidak akan dihitung dalam ingatan resmi!';

  @override
  String get delete_character_tooltip => 'Hapus Karakter';

  @override
  String get tab_basic_story => 'Dasar & Cerita';

  @override
  String get tab_voice => 'Suara Eksklusif';

  @override
  String get tab_relationship => 'Hubungan Sosial';

  @override
  String get save_changes_button => 'Simpan Perubahan';

  @override
  String get section_basic_info => 'Informasi Dasar';

  @override
  String get hint_occupation =>
      'Mendukung banyak identitas, gunakan garis miring atau koma (Contoh: Mahasiswa/Hacker)';

  @override
  String get hint_appearance =>
      'Contoh: Rambut perak panjang, mata amber, selalu memakai jas putih...';

  @override
  String get section_story_identity => 'Cerita dan Identitas Anda';

  @override
  String get story_identity_desc =>
      'Tentukan pembukaan cerita dan pengaturan khusus untuk \"Anda\" di simpanan ini';

  @override
  String get advanced_writing_tips_title => 'Tips Menulis Lanjutan:\n';

  @override
  String get advanced_writing_tips_1 => 'Masukkan dalam cerita atau dialog ';

  @override
  String get advanced_writing_tips_2 => '(Nama Pemain)';

  @override
  String get advanced_writing_tips_3 =>
      ', sistem akan secara otomatis menggantinya dengan nama panggilan asli pemain saat bermain!\n';

  @override
  String get advanced_writing_tips_4 => 'Contoh: \"';

  @override
  String get advanced_writing_tips_5 => '(Nama Pemain)';

  @override
  String get advanced_writing_tips_6 => ', kenapa kamu baru datang sekarang?\"';

  @override
  String get background_label => 'Latar Belakang & Pandangan Dunia Karakter';

  @override
  String get background_hint =>
      'Gambarkan masa lalunya dan pandangan dunianya (seperti: kota modern, ABO, akhir dunia). Contoh: Ini adalah dunia yang dipenuhi zombie, dan dia adalah tentara khusus yang melindungimu...';

  @override
  String get story_summary_label => 'Ringkasan Cerita dalam Satu Kalimat';

  @override
  String get story_initial_label => 'Cerita Pertemuan Awal';

  @override
  String get story_initial_hint =>
      'Contoh: Kamu mendorong pintu dan melihatnya duduk di dekat jendela. Dia menoleh dan berkata: \"(Nama Pemain), kemarilah.\"';

  @override
  String get first_line_label => 'Kalimat Pertama Karakter';

  @override
  String get first_line_hint =>
      'Contoh: (Nama Pemain), akhirnya kamu datang juga.';

  @override
  String get section_personality_evo => 'Evolusi Kepribadian & Afeksi';

  @override
  String get detailed_personality_label => 'Kepribadian Detail';

  @override
  String get detailed_personality_hint =>
      'Gambarkan kepribadian intinya. Contoh: Tsundere, keras di luar lembut di dalam. Dingin pada orang lain, hanya tersenyum pada pemain.';

  @override
  String get affection_evo_desc =>
      'AI akan menentukan kapan afeksi meningkat berdasarkan pengaturan berikut:';

  @override
  String get stage_1_label => 'Tahap 1: Asing/Waspada (Lv1)';

  @override
  String get stage_1_hint =>
      'Reaksi saat pertama kali bertemu. Syarat afeksi (Contoh: sopan, tidak mencampuri privasi).';

  @override
  String get stage_2_label => 'Tahap 2: Akrab/Teman (Lv2)';

  @override
  String get stage_2_hint =>
      'Perubahan setelah akrab. Syarat afeksi (Contoh: berbagi manisan, mengobrol tentang kucing).';

  @override
  String get stage_3_label => 'Tahap 3: Intim/Kekasih (Lv3)';

  @override
  String get stage_3_hint =>
      'Reaksi setelah benar-benar jatuh cinta. Apakah dia akan cemburu? Atau merajuk diam-diam?';

  @override
  String get social_interaction_label => 'Interaksi Sosial & Lingkungan';

  @override
  String get social_interaction_hint =>
      'Contoh: Bagaimana dia memperlakukan orang asing? Bagaimana reaksinya saat menghadapi hal yang dia benci?';

  @override
  String get section_habits => 'Kesukaan & Kebiasaan';

  @override
  String get tone_hint_detail =>
      'Wajib diisi. Contoh: Berbicara singkat, suka bertanya balik. Kata andalannya adalah \"bodoh\". Dilarang menggunakan gaya bahasa terjemahan mesin.';

  @override
  String get dialogue_example_hint =>
      'Pemain: Aku lelah sekali.\nKarakter: (Mengelus kepala) Anak pintar, cepat istirahat.';

  @override
  String get section_easter_eggs => 'Easter Egg & Cerita Spesial';

  @override
  String get no_easter_eggs =>
      'Belum ada Easter Egg, klik tombol di bawah untuk menambah';

  @override
  String get no_scene_change => 'Jangan ganti adegan';

  @override
  String get add_easter_egg_button => 'Tambah Easter Egg Tersembunyi';

  @override
  String get other_extra_info => 'Informasi Tambahan Lainnya';

  @override
  String get visibility_label => 'Visibilitas Karakter';

  @override
  String get visibility_public => 'Publik';

  @override
  String get visibility_private => 'Pribadi';

  @override
  String get section_voice_gen => 'Pembuatan Suara Eksklusif';

  @override
  String get voice_gen_desc =>
      'Masukkan kata perintah untuk memberinya suara yang unik di dunia!\n(Tips: Jika tidak puas setelah dihasilkan, Anda dapat membuatnya ulang kapan saja!)';

  @override
  String get voice_generating_status => 'Sedang meramu suara...';

  @override
  String get voice_select_prompt =>
      'Telah disiapkan tiga jenis suara untukmu, silakan pilih:';

  @override
  String voice_sample_name(int index) {
    return 'Sampel Suara $index';
  }

  @override
  String get voice_sample_desc =>
      'Klik kartu untuk memilih, klik kanan untuk mendengar';

  @override
  String get voice_preparing => 'Suara masih dalam persiapan...';

  @override
  String get voice_retry => 'Batalkan dan coba lagi';

  @override
  String get voice_confirm_selection => 'Aku memilihmu!';

  @override
  String get voice_bind_success_banner =>
      'Suara eksklusif berhasil dihubungkan!';

  @override
  String get voice_remake => 'Buat ulang suara';

  @override
  String get voice_btn_generating => 'Sedang menghasilkan, mohon tunggu...';

  @override
  String get voice_btn_generate =>
      'Masukkan kata perintah untuk menghasilkan suara';

  @override
  String get voice_advanced_tuning => 'Lanjutan: Penyesuaian Emosi Bicara';

  @override
  String get voice_stability_low => 'Liar/Napas';

  @override
  String voice_stability_value(String value) {
    return 'Rasionalitas: $value';
  }

  @override
  String get voice_stability_high => 'Stabil/Tenang';

  @override
  String get voice_style_low => 'Dingin/Tertekan';

  @override
  String voice_style_value(String value) {
    return 'Ekspresi Dramatis: $value';
  }

  @override
  String get voice_style_high => 'Lebay/Penuh Perasaan';

  @override
  String get voice_test_btn_testing => 'Menerapkan emosi...';

  @override
  String get voice_test_btn => 'Dengar emosi saat ini';

  @override
  String get section_social_circle => 'Lingkaran Sosialnya';

  @override
  String get social_circle_desc =>
      'Atur pandangannya terhadap karakter lain. Saat pemain menyebut orang tersebut dalam obrolan, dia akan bereaksi berdasarkan pengaturan ini (Contoh: cemburu, marah).';

  @override
  String get social_no_drama =>
      'Saat ini belum ada perselisihan dengan karakter lain...';

  @override
  String social_target(String name) {
    return 'Target: $name';
  }

  @override
  String social_attitude(String attitude) {
    return 'Pandangan: $attitude';
  }

  @override
  String social_edit_title(String name) {
    return 'Edit pandangan terhadap $name';
  }

  @override
  String get social_attitude_label => 'Pandangan / Sikapnya';

  @override
  String get social_attitude_hint =>
      'Contoh: Merasa orang itu berisik, tapi sebenarnya bergantung padanya...';

  @override
  String get social_save_changes => 'Simpan perubahan';

  @override
  String get social_add_title => 'Tambah Hubungan Karakter';

  @override
  String get social_select_target => 'Pilih target';

  @override
  String get social_thoughts_label => 'Pandangannya terhadap orang ini...';

  @override
  String get social_thoughts_hint =>
      'Contoh: Pemain piano itu terlalu berisik...';

  @override
  String get social_add_confirm => 'Konfirmasi tambah';

  @override
  String get gallery_load_failed =>
      'Gagal memuat gambar \nPastikan jaringan normal.';

  @override
  String gallery_affection_req(int level) {
    return 'Afeksi $level';
  }

  @override
  String get gallery_upload_limit =>
      'Maksimal hanya dapat mengunggah 10 gambar';

  @override
  String get gallery_photo_setup => 'Atur Syarat Buka Foto';

  @override
  String get gallery_photo_desc_label => 'Foto apakah ini?';

  @override
  String get gallery_photo_desc_hint => 'Contoh: Foto piyama, foto kencan';

  @override
  String get gallery_photo_req_label => 'Butuh berapa afeksi untuk membuka?';

  @override
  String get gallery_photo_req_hint => 'Masukkan angka, 0 berarti gratis';

  @override
  String get gallery_cancel_upload => 'Batalkan unggahan';

  @override
  String get gallery_confirm_add => 'Konfirmasi tambah';

  @override
  String get default_photo_desc => 'Foto Eksklusif';

  @override
  String get draft_photo_desc => 'Foto Draf';

  @override
  String get loading_text => 'Memuat...';

  @override
  String get default_unnamed_character => 'Karakter Tanpa Nama';

  @override
  String elevenlabs_error(String code) {
    return 'Kesalahan ElevenLabs: $code';
  }

  @override
  String get voice_sample_script =>
      '(Berdehem) Halo. Ini adalah tes suara eksklusif untukku. Di hari-hari mendatang, aku akan ada di sini bersamamu. Baik saat senang maupun sedih, kamu bisa berbagi denganku. Apakah kamu terbiasa dengan irama dan nada bicara seperti ini? Jika menurutmu bagus, mari kita tetapkan suara ini sebagai suara eksklusifku untuk mengobrol denganmu. Menantikan setiap hari masa depan kita.';

  @override
  String get voice_test_script =>
      'Apakah kamu benar-benar tahu apa yang aku pikirkan setiap kali aku melihatmu? ... Sungguh, aku tidak tahu harus bagaimana menghadapimu.';

  @override
  String get field_background => 'Latar Belakang Karakter';

  @override
  String get field_tone => 'Nada dan Kebiasaan';

  @override
  String get field_initial_story => 'Cerita Awal';

  @override
  String get update_action => 'Perbarui';

  @override
  String get default_new_player => 'Pemain Baru';

  @override
  String get translating_status => 'Menerjemahkan...';

  @override
  String get translate_profile_btn => 'Terjemahkan Profil';

  @override
  String translate_failed(String error) {
    return 'Terjemahan gagal: $error';
  }

  @override
  String get like_own_char_warning =>
      'Tidak bisa menyukai karakter buatan sendiri!';

  @override
  String get like_success_msg =>
      'Suka telah dikirim! Kreator akan sangat senang';

  @override
  String get unlike_success_msg => 'Batal menyukai';

  @override
  String get like_label => 'Suka';

  @override
  String get dislike_label => 'Tidak Suka';

  @override
  String get block_char => 'Blokir karakter ini';

  @override
  String get char_blocked_msg => 'Karakter ini telah diblokir.';

  @override
  String get dislike_dialog_title => 'Kurang suka karakter ini?';

  @override
  String get dislike_dialog_subtitle =>
      'Beri tahu kami alasannya secara rahasia, kami akan meninjaunya:';

  @override
  String get dislike_hint => 'Pengaturan membosankan, gambar tidak sesuai...';

  @override
  String get dislike_thanks =>
      'Terima kasih atas masukannya! Kami telah menerima pesan rahasia Anda.';

  @override
  String get dislike_submit => 'Kirim Rahasia';

  @override
  String get report_title => 'Laporkan Komentar';

  @override
  String get report_subtitle =>
      'Pilih alasan pelaporan:\nKami akan meninjau konten segera setelah pelaporan.';

  @override
  String get report_opt_1 => 'Konten pornografi atau kekerasan sadis';

  @override
  String get report_opt_2 => 'Fitnah, penghinaan, atau menyerang karakter';

  @override
  String get report_opt_3 => 'Ujaran kebencian atau serangan pribadi';

  @override
  String get report_opt_4 => 'Pesan spam atau penipuan iklan';

  @override
  String get report_opt_5 => 'Konten tidak pantas lainnya';

  @override
  String get report_confirm => 'Konfirmasi Laporan';

  @override
  String get report_success =>
      'Laporan berhasil, notifikasi telah diterima! Konten akan segera ditinjau ';

  @override
  String get report_failed =>
      'Laporan gagal, silakan periksa koneksi internet.';

  @override
  String get lore_delete_title => 'Peringatan: Hapus Memori';

  @override
  String get lore_delete_content =>
      'Memori ini akan hilang sepenuhnya setelah dihapus, yakin ingin menghapusnya?';

  @override
  String get lore_delete_cancel => 'Salah tekan';

  @override
  String get lore_delete_confirm => 'Konfirmasi Hapus';

  @override
  String get lore_delete_success => 'Fragmen memori telah dihapus sepenuhnya.';

  @override
  String get lore_add_title => 'Tulis Memori Baru ';

  @override
  String get lore_edit_title => 'Edit Fragmen Memori ';

  @override
  String get lore_title_label => 'Judul Memori';

  @override
  String get lore_title_hint => 'Contoh: Hari hujan saat pertama kali bertemu';

  @override
  String get lore_teaser_label => 'Ringkasan / Pengantar';

  @override
  String get lore_teaser_hint => 'Deskripsi singkat yang muncul di kartu...';

  @override
  String get lore_content_label => 'Isi Memori Lengkap';

  @override
  String get lore_content_hint =>
      'Tuliskan cerita detail atau pengaturan di sini...';

  @override
  String get lore_lock_label => ' Segel Memori Ini';

  @override
  String get lore_lock_desc =>
      'Setelah dicentang, hanya kreator yang bisa melihat, pemain tidak bisa melihatnya';

  @override
  String get lore_empty_error => 'Judul dan isi tidak boleh kosong!';

  @override
  String get lore_add_success => 'Memori baru telah berhasil disegel!';

  @override
  String get lore_publish => 'Publikasikan Memori';

  @override
  String get lore_save_edit => 'Simpan Perubahan';

  @override
  String lore_write_first(Object pronoun) {
    return 'Ayo tulis kenangan pertama untuk $pronoun!';
  }

  @override
  String lore_waiting(Object pronoun) {
    return 'Menantikan cerita bersama $pronoun...';
  }

  @override
  String get lore_sealed_msg =>
      'Memori ini telah disegel, saat ini tidak dapat dilihat.';

  @override
  String get lore_not_open_msg => 'Memori ini belum dibuka untuk umum...';

  @override
  String get lore_unnamed => 'Fragmen Tanpa Nama';

  @override
  String get lore_add_btn_limit => 'Tulis fragmen memori baru (Maksimal 10)';

  @override
  String get lore_collapse => 'Tutup Surat';

  @override
  String get echo_delete_title => 'Hapus Komentar';

  @override
  String get echo_delete_content =>
      'Yakin ingin menghapus Gema Waktu ini?\nSetelah dihapus, tidak akan bisa dikembalikan lagi!';

  @override
  String get echo_keep => 'Simpan';

  @override
  String get echo_clear_success => 'Gema waktu telah dibersihkan';

  @override
  String get echo_energy_full_title => 'Energi Alam Semesta Mencapai Batas';

  @override
  String get echo_energy_full_content =>
      'Energi waktu Anda telah mencapai batas (Maksimal 3), hapus pengalaman lama Anda untuk membuka catatan alam semesta yang baru!';

  @override
  String get echo_write_title => 'Tinggalkan Gema Waktumu';

  @override
  String get echo_write_subtitle =>
      'Tuliskan pengalamanmu di sini atau kutipan yang menyentuh hati!';

  @override
  String get echo_hint =>
      '「Bahkan jika dunia kiamat, aku akan memprioritaskan napasmu...」';

  @override
  String get echo_theme_label => 'Pilih bingkai catatan:';

  @override
  String get theme_butterfly => 'Kupu-kupu';

  @override
  String get theme_sprout => 'Tunas';

  @override
  String get theme_star => 'Langit Berbintang';

  @override
  String get theme_planet => 'Planet';

  @override
  String get echo_publish_btn => 'Publikasikan Catatan Waktu';

  @override
  String get echo_wall_title => 'Dinding Gema Waktu';

  @override
  String get echo_leave_memory => 'Tinggalkan Pengalaman';

  @override
  String get echo_empty_msg =>
      'Belum ada penjelajah waktu yang meninggalkan catatan...\nApakah Anda ingin menjadi yang pertama?';

  @override
  String get creator_label => 'Kreator';

  @override
  String get follow_btn => 'Ikuti';

  @override
  String get followed_btn => 'Diikuti';

  @override
  String get follow_own_warning =>
      'Kreator tidak bisa mengikuti diri sendiri! ';

  @override
  String follow_success_msg(String playerName, String creatorName) {
    return '$playerName mengikuti $creatorName!';
  }

  @override
  String get mailbox_follow_title => 'Mendapatkan Penjaga Baru';

  @override
  String mailbox_follow_body(String playerName) {
    return '$playerName baru saja mengikuti Anda!';
  }

  @override
  String get tab_private_profile => 'Profil Pribadi';

  @override
  String get tab_memory_fragments => 'Fragmen Memori';

  @override
  String get tab_time_echoes => 'Gema Waktu';

  @override
  String get chat_free_btn => 'Obrolan (Gratis)';

  @override
  String get start_story_btn => 'Mulai Cerita';

  @override
  String get default_chat_initial => 'Ada perlu denganku?';

  @override
  String get gallery_title => 'Latar Belakang Panggilan Eksklusif';

  @override
  String gallery_current_affection(String value) {
    return 'Tingkat afeksi saat ini: $value';
  }

  @override
  String get gallery_empty => 'Belum ada foto di album';

  @override
  String gallery_unlocked_msg(String desc) {
    return 'Latar belakang diatur ke \"$desc\"!';
  }

  @override
  String gallery_lock_msg(String value) {
    return 'Capai tingkat afeksi $value untuk membuka kunci!';
  }

  @override
  String get gallery_reset_bg => 'Latar belakang panggilan default dipulihkan';

  @override
  String get background_story_title => 'Kisah Pertemuan Pertama';

  @override
  String get background_story_empty =>
      'Karakter ini sangat misterius dan belum memiliki kisah pertemuan pertama...';

  @override
  String followed_creator_msg(String creatorName) {
    return 'Telah mengikuti $creatorName';
  }

  @override
  String get mailbox_title => 'Kotak Surat Eksklusif';

  @override
  String get mailbox_empty =>
      'Kotak surat kosong, ayo buat postingan untuk menarik perhatiannya!';

  @override
  String get new_notification => 'Notifikasi Baru';

  @override
  String get default_he => 'Dia';

  @override
  String affection_upgrade_title(String charName) {
    return 'Kasih sayang $charName kepadamu telah meningkat!';
  }

  @override
  String get flower_reward => 'Mendapatkan 5 Poin Bunga';

  @override
  String get affection_quote_lv5 =>
      '「Aku tidak menyangka... kamu sudah menjadi begitu penting bagiku. Begitu penting sampai... aku tidak bisa membayangkan dunia tanpamu.」';

  @override
  String get affection_quote_lv4 =>
      '「Hal paling beruntung dalam hidupku mungkin adalah hari itu, saat aku menoleh dan melihatmu.」';

  @override
  String get affection_quote_lv3 =>
      '「Akhir-akhir ini... aku menyadari bahwa aku lebih sering melamun, dan kepalaku sepenuhnya berisi tentangmu.」';

  @override
  String get affection_quote_lv2 =>
      '「Karena ini adalah ajakanmu, bukan tidak mungkin bagiku untuk meluangkan sedikit waktu.」';

  @override
  String get affection_quote_lv1 =>
      '「Akhir-akhir ini sering melihatmu, rasanya... aku tidak membenci frekuensi pertemuan seperti ini.」';

  @override
  String get affection_quote_lv0 =>
      '「Ternyata kamu ada di sini juga, apakah ini semacam takdir yang aneh?」';

  @override
  String get lore_edit_success => 'Fragmen memori berhasil diperbarui!';

  @override
  String get delete_failed_network =>
      'Gagal menghapus, silakan periksa jaringan atau izin.';

  @override
  String get ai_chat_language => 'Bahasa Indonesia';

  @override
  String get ai_chat_language_code => 'id-ID';

  @override
  String get chat_home_title => 'Pesan';

  @override
  String get call_memory_tooltip => 'Memori Panggilan';

  @override
  String get login_to_view_chat => 'Silakan login untuk melihat riwayat chat';

  @override
  String load_chat_failed(String error) {
    return 'Gagal memuat daftar chat: $error';
  }

  @override
  String get chat_list_empty => 'Ruang chat kosong...';

  @override
  String get go_to_encounter =>
      'Pergi ke \"Encounter\" untuk mencari seseorang!';

  @override
  String confirm_delete_chat(String charName) {
    return 'Yakin ingin menghapus percakapan dengan $charName?';
  }

  @override
  String affection_score_short(String score) {
    return 'Afeksi $score';
  }

  @override
  String get character_not_found =>
      'Data tidak ditemukan, karakter mungkin telah dihapus.';

  @override
  String get preparing_chat_room => 'Menyiapkan ruang chat eksklusif Anda...';

  @override
  String get rename_chat_title => 'Beri nama memori ini';

  @override
  String get rename_chat_hint =>
      'Contoh: Ganti (Cheng Yu) menjadi (Hitung Mundur Cerai)';

  @override
  String get save_tag_btn => 'Simpan Label';

  @override
  String get room_name_updated => 'Nama ruangan diperbarui!';

  @override
  String update_failed(String error) {
    return 'Pembaruan gagal: $error';
  }

  @override
  String get chat_mode_daily => 'Harian';

  @override
  String get chat_mode_story => 'Cerita';

  @override
  String get chat_mode_immersive => 'Imersif';

  @override
  String get chat_mode_gemini => 'Obrolan';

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
      'Data karakter tidak ditemukan, silakan kembali dan coba lagi atau periksa jaringan.';

  @override
  String get chat_jump_success => 'Berhasil melompat ke memori ini';

  @override
  String get chat_create_room_failed =>
      'Koneksi tampaknya tidak stabil, gagal membuat ruang chat, silakan coba lagi.';

  @override
  String get chat_secret_file_title => 'File Rahasia';

  @override
  String get chat_secret_file_desc =>
      'File jiwa karakter ini telah diarsipkan atau diatur ke privasi, detail saat ini tidak dapat dilihat.';

  @override
  String get chat_understood => 'Mengerti';

  @override
  String chat_egg_unlocked(String title) {
    return 'Mendapatkan memori baru: $title';
  }

  @override
  String get chat_egg_saved => 'Telah disimpan otomatis ke tas eksklusif';

  @override
  String get chat_points_not_enough_title => 'Bunga tidak cukup';

  @override
  String get chat_points_not_enough_desc =>
      'Bungamu tidak cukup! Silakan pergi ke toko untuk mengisi ulang.';

  @override
  String chat_call_confirm_title(String name) {
    return 'Ingin menelepon $name?';
  }

  @override
  String get chat_call_rule_1 => 'Setiap panggilan akan memotong 20 poin bunga';

  @override
  String get chat_call_rule_2 =>
      'Waktu panggilan adalah satu menit, jika tidak nyaman berbicara bisa melalui teks';

  @override
  String get chat_call_rule_3 =>
      'Disarankan menggunakan earphone untuk mendengar suaranya dengan lebih jelas';

  @override
  String get chat_call_btn_cancel => 'Jangan dulu';

  @override
  String get chat_call_pref_title => 'Atur preferensi panggilan Anda';

  @override
  String get chat_call_lang_select => 'Pilih bahasa panggilan';

  @override
  String get chat_call_save_memory => 'Simpan memori panggilan ini';

  @override
  String get chat_call_save_memory_desc =>
      'Dapat didengarkan kembali setelah panggilan selesai';

  @override
  String get chat_call_btn_start => 'Mulai panggilan';

  @override
  String chat_points_shortage(String points) {
    return 'Poin bunga tidak cukup! Saat ini ada $points poin';
  }

  @override
  String get chat_room_not_ready =>
      'Ruang chat belum siap, silakan masuk kembali.';

  @override
  String get chat_stop_generating_msg =>
      'Berhenti membalas, poin tidak dipotong';

  @override
  String get chat_heartbeat_up => 'Jantungnya berdebar kencang...';

  @override
  String get chat_heartbeat_down => 'Tatapannya menjadi dingin...';

  @override
  String get chat_msg_copy => 'Salin konten';

  @override
  String get chat_msg_copied => 'Berhasil disalin ke papan klip!';

  @override
  String get chat_msg_report => 'Laporkan kotak pesan ini';

  @override
  String get chat_msg_suggest => 'Beri saran';

  @override
  String get chat_report_title => 'Laporkan percakapan ini';

  @override
  String get chat_report_lang => 'Muncul bahasa asing';

  @override
  String get chat_report_inapp => 'Balasan tidak pantas';

  @override
  String get chat_report_context => 'Konteks tidak nyambung';

  @override
  String get chat_report_other => 'Alasan lainnya';

  @override
  String get chat_report_hint =>
      'Silakan deskripsikan masalah yang Anda hadapi...';

  @override
  String get chat_report_submit => 'Kirim';

  @override
  String get chat_report_success =>
      ' Laporan telah dikirim, kami akan segera melakukan penyesuaian';

  @override
  String get chat_suggest_title => 'Beri saran';

  @override
  String get chat_suggest_hint => 'Silakan tuliskan masukan berharga Anda...';

  @override
  String get chat_suggest_success =>
      'Terima kasih atas sarannya, kami akan segera memprosesnya';

  @override
  String get chat_del_warn =>
      'Pesan yang dihapus tidak akan bisa dikembalikan.';

  @override
  String get chat_reset_title => 'Reset memori';

  @override
  String get chat_reset_desc =>
      'Silakan pilih tingkat reset:\n\n1. 【Hanya Chat】: Bersihkan riwayat chat, tapi tetap pertahankan afeksi.\n2. 【Reset Total】: Semuanya kembali ke nol, seperti pertama kali bertemu.';

  @override
  String get chat_reset_only_chat => 'Hanya riwayat chat';

  @override
  String get chat_reset_full => 'Reset total';

  @override
  String get chat_reset_full_msg =>
      'Semuanya telah kembali ke awal, dia tidak lagi mengingatmu...';

  @override
  String get chat_reset_chat_msg =>
      'Chat telah dikosongkan, tapi cintanya padamu tetap ada.';

  @override
  String get chat_edit_ai_hint => 'Edit balasannya...';

  @override
  String get chat_edit_user_hint => 'Silakan masukkan konten baru...';

  @override
  String chat_no_voice_msg(String name) {
    return 'Saat ini belum ada suara $name...';
  }

  @override
  String get chat_poke_btn => 'Colek';

  @override
  String get chat_poke_success =>
      'Sudah bantu colek kreatornya! Silakan nantikan suaranya segera hadir~';

  @override
  String chat_gift_points_needed(String cost) {
    return 'Poin bunga tidak cukup! Perlu $cost poin';
  }

  @override
  String get chat_levelup_soulmate => 'Pasangan Sejati';

  @override
  String get chat_levelup_normal => 'Hubungan meningkat!';

  @override
  String get chat_levelup_btn_soulmate => 'Terukir dalam jiwa';

  @override
  String get chat_levelup_btn_normal => 'Terima dengan debar jantung';

  @override
  String get chat_loc_title => 'Kirim lokasi virtual';

  @override
  String get chat_loc_custom_btn => 'Kirim lokasi kustom';

  @override
  String get chat_loc_hint => 'Masukkan tempat lain... (Contoh: Di hatimu)';

  @override
  String get chat_loc_1 => 'Di bawah rumahmu';

  @override
  String get chat_loc_2 => 'Di sekolah';

  @override
  String get chat_loc_3 => 'Di kafe yang baru saja dilewati';

  @override
  String get chat_loc_4 => 'Di minimarket';

  @override
  String get chat_interact_title => 'Ingin melakukan apa padanya?';

  @override
  String get chat_interact_action => 'Colekan dan gerakan kecil';

  @override
  String get chat_interact_gift => 'Kirim hadiah kecil (menggunakan bunga )';

  @override
  String get chat_action_poke => 'Colek pipi';

  @override
  String get chat_action_hug => 'Minta peluk';

  @override
  String get chat_action_hand => 'Diam-diam menggenggam tangan';

  @override
  String get chat_dice_btn => 'Lempar dadu';

  @override
  String get chat_loading_failed =>
      'Gagal memuat memori, silakan kembali dan coba lagi.';

  @override
  String get chat_test_mode_msg =>
      'Mode tes telah dibuka, ayo mengobrol bebas! (Chat tidak akan disimpan)';

  @override
  String get chat_empty_msg => 'Mulailah perjalanan mendebarkan bersamanya!';

  @override
  String get chat_ai_typing => 'Pihak lawan sedang membalas...';

  @override
  String get chat_input_hint_default =>
      'Apa yang ingin kamu katakan padanya...';

  @override
  String get chat_typing_indicator => 'Sedang mengetik...';

  @override
  String get chat_menu_search => 'Cari percakapan';

  @override
  String get chat_menu_gallery => 'Memori dan latar belakang eksklusif';

  @override
  String get chat_menu_aboutme => 'Tentang saya';

  @override
  String get chat_menu_memo => 'Memo untuknya';

  @override
  String get chat_menu_period => 'Pelacak menstruasi';

  @override
  String get chat_menu_reset => 'Reset memori';

  @override
  String get chat_search_hint =>
      'Percakapan manis mana yang ingin kamu kenang kembali?';

  @override
  String get chat_search_empty => 'Memori ini tidak ditemukan';

  @override
  String get chat_search_you => 'Kamu berkata';

  @override
  String get chat_search_him => 'Dia berkata';

  @override
  String get chat_tool_backpack => 'Tas';

  @override
  String get chat_tool_story => 'Ringkasan cerita';

  @override
  String get chat_tool_photo => 'Foto';

  @override
  String get chat_tool_record => 'Rekaman suara';

  @override
  String get chat_tool_profile => 'File ShiGuang';

  @override
  String get chat_tool_interact => 'Cara interaksi';

  @override
  String get chat_record_recording => 'Merekam...';

  @override
  String get chat_record_start => 'Klik mikrofon untuk mulai merekam';

  @override
  String get chat_record_done => 'Rekaman selesai';

  @override
  String get chat_mode_daily_desc =>
      'Obrolan harian yang santai dan menyenangkan, seperti teman!';

  @override
  String get chat_mode_story_desc => 'Perkembangan cerita seperti novel.';

  @override
  String get chat_mode_immersive_desc =>
      'Pengalaman sensorik maksimal, interaksi mendalam tanpa batas.';

  @override
  String get chat_switch_mode_title => 'Ganti mode chat';

  @override
  String get chat_voice_call => 'Panggilan suara';

  @override
  String chat_sys_gift(String playerName, String giftName) {
    return '【Kejadian Sistem】$playerName mengirimkan sebuah 【$giftName】.';
  }

  @override
  String get rel_title_soulmate => 'Belahan Jiwa/Cinta Mendalam';

  @override
  String get rel_title_lover => 'Masa Kasmaran/Pacar Eksklusif';

  @override
  String get rel_title_ambiguous => 'Masa Pendekatan/Saling Menguji';

  @override
  String get rel_title_friend => 'Teman Biasa/Benih Suka Tumbuh';

  @override
  String get rel_title_acquaintance => 'Sekadar Kenal/Sedikit Familier';

  @override
  String get rel_title_stranger => 'Orang Asing/Pertemuan Pertama';

  @override
  String get rel_title_tense => 'Hubungan Tegang/Mulai Bosan';

  @override
  String get rel_title_avoiding => 'Seperti Orang Asing/Sengaja Menghindar';

  @override
  String get rel_title_hostile => 'Sangat Jijik/Permusuhan Dingin';

  @override
  String get rel_title_nemesis => 'Musuh Bebuyutan/Tak Akan Pernah Bertemu';

  @override
  String get rel_msg_soulmate =>
      '「Aku tidak menyangka... kamu sudah menjadi begitu penting bagiku. Begitu penting sampai... aku tidak bisa membayangkan dunia tanpamu.」';

  @override
  String get rel_msg_lover =>
      '「Hal paling beruntung dalam hidupku mungkin adalah hari itu, saat aku menoleh dan melihatmu.」';

  @override
  String get rel_msg_ambiguous =>
      '「Akhir-akhir ini... aku menyadari bahwa aku lebih sering melamun, dan kepalaku sepenuhnya berisi tentangmu.」';

  @override
  String get rel_msg_friend =>
      '「Karena ini adalah ajakanmu, bukan tidak mungkin bagiku untuk meluangkan sedikit waktu.」';

  @override
  String get rel_msg_acquaintance =>
      '「Akhir-akhir ini sering melihatmu, rasanya... aku tidak membenci frekuensi pertemuan seperti ini.」';

  @override
  String get rel_msg_stranger =>
      '「Ternyata kamu ada di sini juga, apakah ini semacam takdir yang aneh?」';

  @override
  String chat_edit_char_count(String count) {
    return '$count karakter';
  }

  @override
  String get chat_mysterious_player => 'Pemain Misterius';

  @override
  String chat_poke_message(String playerName, String characterName) {
    return 'Pemain $playerName tidak sabar mendengar suara $characterName, ayo segera buat!';
  }

  @override
  String get gift_heart => 'Hati';

  @override
  String get gift_flower => 'Bunga';

  @override
  String get gift_sun => 'Matahari';

  @override
  String get gift_confetti => 'Konfeti';

  @override
  String get gift_coffee => 'Kopi';

  @override
  String get gift_cake => 'Kue';

  @override
  String get chat_action_poke_prompt =>
      '(Pemain tiba-tiba menjulurkan tangan dan mencolek pipimu dengan nakal)';

  @override
  String get chat_action_hug_prompt =>
      '(Pemain merentangkan tangan dengan manja, meminta pelukan hangat)';

  @override
  String get chat_action_hand_prompt =>
      '(Pemain diam-diam menggenggam tanganmu di bawah meja)';

  @override
  String get chat_menu_send_location => 'Kirim Lokasi Virtual';

  @override
  String get weekday_mon => '(Sen)';

  @override
  String get weekday_tue => '(Sel)';

  @override
  String get weekday_wed => '(Rab)';

  @override
  String get weekday_thu => '(Kam)';

  @override
  String get weekday_fri => '(Jum)';

  @override
  String get weekday_sat => '(Sab)';

  @override
  String get weekday_sun => '(Min)';

  @override
  String chat_egg_unlocked_dynamic(String memoryName) {
    return 'Mendapatkan memori baru: $memoryName';
  }

  @override
  String get chat_egg_saved_his_backpack =>
      'Telah disimpan otomatis ke tas eksklusifnya';

  @override
  String get chat_profile_updated_msg =>
      'File ShiGuang telah diperbarui! Dia akan mengingat pengaturan terbarumu';

  @override
  String get comment_loading_author => 'Memuat...';

  @override
  String comment_post_failed(String error) {
    return 'Gagal mengirim komentar, periksa koneksi internet: $error';
  }

  @override
  String get comment_delete_confirm_desc =>
      'Apakah Anda yakin ingin menghapus komentar ini secara permanen?';

  @override
  String get comment_delete_failed =>
      'Gagal menghapus, silakan periksa koneksi jaringan Anda';

  @override
  String get comment_identity_title => 'Pilih Identitas';

  @override
  String get comment_identity_myself => 'Saya sendiri';

  @override
  String get comment_report_title => 'Konfirmasi Laporan';

  @override
  String get comment_report_rules_title => 'Aturan Pelaporan Komentar';

  @override
  String get comment_report_rules_desc =>
      'Pelanggaran 1: Peringatan sistem dan satu catatan pelanggaran.\n2⃣ Pelanggaran 2: Dilarang berkomentar selama 1 hari.\n3⃣ Pelanggaran Berulang: Fitur laporan dinonaktifkan selama 14 hari dan visibilitas komentar dikurangi.\n\nUntuk tindakan jahat yang parah:\nInteraksi dengan karakter dilarang selama 1 hari, dan ID akan dipajang di papan pengumuman selama 3 hari (dilarang mengganti ID selama periode ini).\n\nSetelah laporan dikirim, hasil tinjauan akhir akan dikirimkan melalui [Email dalam game].\nHarap saling menghormati dan melaporlah dengan bijak.';

  @override
  String get comment_report_understood => 'Saya mengerti';

  @override
  String get comment_report_confirm_desc =>
      'Apakah Anda yakin ingin melaporkan komentar ini?\nPelaporan palsu dapat dikenakan sanksi.';

  @override
  String get comment_report_submit_btn => 'Konfirmasi Laporan';

  @override
  String get comment_report_success =>
      'Terima kasih atas laporan Anda, kami akan segera memverifikasinya!';

  @override
  String get comment_report_failed =>
      'Gagal mengirim laporan, silakan coba lagi nanti.';

  @override
  String get comment_option_delete => 'Hapus Komentar';

  @override
  String get comment_option_report => 'Laporkan Komentar';

  @override
  String comment_time_days_ago(String days) {
    return '$days hari yang lalu';
  }

  @override
  String comment_time_hours_ago(String hours) {
    return '$hours jam yang lalu';
  }

  @override
  String comment_time_mins_ago(String mins) {
    return '$mins menit yang lalu';
  }

  @override
  String get comment_time_just_now => 'Baru saja';

  @override
  String get comment_sheet_title => 'Komentar';

  @override
  String get comment_empty_state => 'Belum ada komentar, jadilah yang pertama!';

  @override
  String get comment_reply_btn => 'Balas';

  @override
  String comment_replying_to(String name) {
    return 'Membalas @$name';
  }

  @override
  String comment_input_hint(String name) {
    return 'Berkomentar sebagai $name...';
  }

  @override
  String char_story_expect(String pronoun) {
    return 'Menantikan cerita dengan $pronoun...';
  }

  @override
  String get common_update_failed =>
      'Pembaruan gagal, silakan periksa jaringan';

  @override
  String get char_edit_fragment => 'Edit Fragmen';

  @override
  String char_dislikes(String dislikes) {
    return 'Tidak suka: $dislikes';
  }

  @override
  String char_likes(String likes) {
    return 'Suka: $likes';
  }

  @override
  String char_age_occupation(String age, String job) {
    return '$age tahun | $job';
  }

  @override
  String get common_got_it => 'Mengerti';

  @override
  String get common_add_failed => 'Gagal menambahkan, silakan periksa jaringan';

  @override
  String common_delete_failed_with_err(String error) {
    return 'Gagal menghapus, silakan periksa status jaringan: $error';
  }

  @override
  String get char_exclusive_guardian => 'Pelindung Eksklusif';

  @override
  String mailbox_like_body(String playerName, String charName) {
    return '$playerName menyukai $charName!';
  }

  @override
  String chat_translation_prefix(String content) {
    return '[Terj] $content (Ini adalah konten emosional yang diterjemahkan)';
  }

  @override
  String get player_default_nickname => 'Pengembara';

  @override
  String get moment_create_title => 'Buat Postingan Baru';

  @override
  String get moment_create_post_btn => 'Posting';

  @override
  String get moment_create_hint => 'Bagikan sesuatu yang baru...';

  @override
  String get moment_create_error_empty =>
      'Setidaknya diperlukan teks atau gambar!';

  @override
  String get moment_create_error_failed =>
      'Gagal memposting, silakan coba lagi nanti';

  @override
  String get moment_create_visibility_public =>
      'Publik (Terlihat oleh semua orang)';

  @override
  String get moment_create_visibility_private =>
      'Privat (Hanya terlihat oleh teman)';

  @override
  String chat_player_sent_location(String location) {
    return '(Pemain mengirimkan lokasi: $location)';
  }

  @override
  String get chat_you => 'Kamu';

  @override
  String get chat_opponent => 'Lawan';

  @override
  String chat_dice_duel_result(String name) {
    return '【Acara Sistem】Duel dadu dengan $name! Hasilnya keluar...';
  }

  @override
  String get chat_loading_status => 'Sedang memuat...';

  @override
  String chat_error_load_msg(String error) {
    return 'Gagal memuat pesan: $error';
  }

  @override
  String get chat_voice_msg_label => 'Pesan suara';

  @override
  String chat_special_story_trigger(String title) {
    return '【Cerita Khusus Terbuka: $title】';
  }

  @override
  String common_edit_failed(String error) {
    return 'Gagal mengedit: $error';
  }

  @override
  String common_reset_failed(String error) {
    return 'Gagal mengatur ulang: $error';
  }

  @override
  String get chat_default_greeting => 'Halo...';

  @override
  String get chat_memory_cleared => 'Memori telah dibersihkan sepenuhnya';

  @override
  String get chat_history_reset => 'Percakapan telah diatur ulang';

  @override
  String chat_profile_full(String name, String identity, String birthday,
      String height, String appearance, String job, String intro) {
    return '【 Profil ShiGuang Eksklusif - $name 】\n━━━━━━━━━━━━━━━━━━\nNama: $identity\nUlang Tahun: $birthday\nTinggi: $height\nPenampilan: $appearance\nPekerjaan: $job\n\n【 Tentang Serpihan Jiwanya 】\n$intro\n━━━━━━━━━━━━━━━━━━';
  }

  @override
  String chat_profile_locked(String nickname, String birthday) {
    return '【 Profil ShiGuang Eksklusif 】\n━━━━━━━━━━━━━━━━━━\nNama Panggilan: $nickname\nUlang Tahun: $birthday\n\nData karakter lainnya belum terbuka...\n(Isi profil lengkap agar dia lebih mengenalmu di alam semesta paralel! )\n━━━━━━━━━━━━━━━━━━';
  }

  @override
  String get profile_unnamed_file => 'File Tanpa Nama';

  @override
  String get chat_default_player_name => 'Pemain';

  @override
  String get error_system_confusion =>
      'Sistem sedikit bingung, silakan coba lagi.';

  @override
  String get error_msg_send_failed =>
      'Gagal mengirim pesan, silakan coba lagi.';

  @override
  String get error_system_busy => 'Sistem sibuk, silakan coba lagi nanti.';

  @override
  String get error_network_unavailable =>
      'Saat ini tidak dapat terhubung, silakan coba lagi.';

  @override
  String chat_call_ended(String name, String time) {
    return 'Panggilan berakhir, berbicara dengan $name selama $time';
  }

  @override
  String chat_exclusive_story(String title) {
    return 'Cerita Eksklusif: $title';
  }

  @override
  String chat_teaser_exclusive(String name) {
    return 'Ini adalah memori tersembunyi yang eksklusif untukmu dan $name...';
  }

  @override
  String chat_teaser_keyword(String keyword) {
    return 'Memori eksklusif tentang \"$keyword\" telah terbuka diam-diam...';
  }

  @override
  String chat_hidden_event_trigger(String title, String scene) {
    return '【Pemicu Acara Tersembunyi: $title】\n$scene';
  }

  @override
  String get chat_first_line_fallback =>
      '......(Dia menatapmu dengan tenang, seolah menunggumu berbicara lebih dulu)';

  @override
  String get chat_new_room_created => 'Ruang obrolan baru telah dibuat';

  @override
  String portfolio_title(String nickname) {
    return 'Portofolio $nickname';
  }

  @override
  String get enter_secret_studio => 'Masuk ke studio rahasiaku';

  @override
  String get no_public_character_mine =>
      'Kamu belum menerbitkan karakter publik apa pun!\nAyo pergi ke studio dan buat satu';

  @override
  String get no_public_character_other =>
      'Kreator ini belum menerbitkan karakter apa pun...';

  @override
  String get delete_draft_title => 'Hapus Draf';

  @override
  String get confirm_delete_draft_msg =>
      'Yakin ingin menghapus karakter yang belum selesai ini?\n(Tidak dapat dipulihkan setelah dihapus)';

  @override
  String get draft_cleared_success => 'Draf berhasil dibersihkan';

  @override
  String get login_required_for_studio =>
      'Silakan login terlebih dahulu untuk masuk ke studio!';

  @override
  String get my_secret_studio_title => 'Studio Rahasiaku';

  @override
  String get create_new_character_btn => 'Buat Karakter Baru';

  @override
  String get unnamed_draft => 'Draf Tanpa Nama';

  @override
  String get click_to_edit_story =>
      'Klik untuk melanjutkan mengedit ceritanya...';

  @override
  String get label_draft => 'Draf';

  @override
  String get studio_empty_title => 'Studio saat ini kosong';

  @override
  String get studio_empty_subtitle =>
      'Klik sudut bawah untuk mulai membuat karakter pertamamu!';

  @override
  String get common_no_changes => 'Tidak ada perubahan';

  @override
  String get moment_updated_success => 'Postingan diperbarui!';

  @override
  String common_save_failed(String error) {
    return 'Gagal menyimpan: $error';
  }

  @override
  String get moment_edit_title => 'Edit Postingan';

  @override
  String get action_change_image => 'Ganti gambar';

  @override
  String get action_remove_image => 'Hapus gambar';

  @override
  String get moment_delete_confirm_title =>
      'Yakin ingin menghapus postingan ini?';

  @override
  String get moment_delete_confirm_content =>
      'Setelah dihapus, kenangan Momen ini akan hilang!';

  @override
  String get action_confirm_delete => 'Konfirmasi Hapus';

  @override
  String get friend_unknown => 'Seorang teman';

  @override
  String moment_like_yours(String nickname) {
    return '$nickname menyukai postinganmu!';
  }

  @override
  String moment_like_others(String nickname, String authorName) {
    return '$nickname merasa $authorName sangat menawan dan memberikan suka!';
  }

  @override
  String get moment_like_success => 'Debaran hatimu telah tersampaikan!';

  @override
  String get moment_notification_new_like => 'Suka baru!';

  @override
  String moment_mention_mail_body(String nickname, String name) {
    return '$nickname menyebut @$name dalam postingan!';
  }

  @override
  String get moment_detail_title => 'Detail Postingan';

  @override
  String get moment_not_found => 'Postingan ini sepertinya sudah hilang...';

  @override
  String get moment_comment_title => 'Komentar Momen';

  @override
  String get moment_comment_empty =>
      'Belum ada komentar, jadilah yang pertama memberikan respon!';

  @override
  String moment_replying_to(String name) {
    return 'Membalas @$name';
  }

  @override
  String moment_reply_hint(String name) {
    return 'Balas @$name...';
  }

  @override
  String get moment_leave_comment_hint => 'Berikan responmu...';

  @override
  String get moment_delete_permanent_confirm =>
      'Postingan ini akan dihapus secara permanen. Apakah Anda yakin?';

  @override
  String get moment_action_delete => 'Hapus Postingan';

  @override
  String get moment_action_report => 'Laporkan postingan ini';

  @override
  String get moment_action_share => 'Bagikan postingan ini';

  @override
  String get moment_forward_hint => 'Teruskan postingan ini ke karakter...';

  @override
  String moment_reply_private(String name) {
    return 'Balas pesan pribadi ke $name';
  }

  @override
  String moment_go_to_chat_msg(String name) {
    return 'Ayo mengobrol dengan $name membawa postingan ini!';
  }

  @override
  String get moment_share_to_apps => 'Bagikan ke aplikasi lain';

  @override
  String moment_likes_label(String count) {
    return '$count Daun';
  }

  @override
  String moment_external_share_content(
      String appName, String author, String content, String appLink) {
    return '【$appName】Ayo lihat postingan $author: $content\n\nUnduh sekarang dan mulai momen eksklusifmu: $appLink';
  }

  @override
  String get moment_forward_title =>
      'Teruskan ke karakter yang sedang mengobrol';

  @override
  String get moment_forward_empty_state =>
      'Kamu belum memiliki obrolan aktif!\nPergi ke Lobi untuk menemukan seseorang yang spesial';

  @override
  String moment_forward_template(String author, String content) {
    return '【Meneruskan sebuah postingan】\nPenulis: $author\nKonten: $content';
  }

  @override
  String moment_forward_success(String name) {
    return 'Sudah dibagikan diam-diam ke $name!';
  }

  @override
  String get action_send => 'Kirim';

  @override
  String get memo_delete_confirm =>
      'Apakah Anda yakin ingin menghapus memo ini? Tindakan ini tidak dapat dibatalkan.';

  @override
  String get memo_add_title => 'Tambah Memo';

  @override
  String get memo_edit_title => 'Edit Memo';

  @override
  String memo_hint_text(String name) {
    return 'Apa yang ingin Anda catat tentang $name?';
  }

  @override
  String get memo_label_reminder_date => 'Tanggal Pengingat:';

  @override
  String get memo_action_save => 'Simpan Memo';

  @override
  String get memo_error_empty_content => 'Konten tidak boleh kosong!';

  @override
  String memo_list_title(String name) {
    return 'Memo dengan $name';
  }

  @override
  String get memo_empty_state =>
      'Belum ada memo!\nKlik pojok kanan atas untuk menambahkannya!';

  @override
  String memo_reminder_date_display(String date) {
    return 'Tanggal Pengingat: $date';
  }

  @override
  String get daily_gift_title => 'Hadiah Harian Waktu';

  @override
  String daily_login_welcome(String appName, String amount) {
    return 'Selamat datang kembali di $appName!\nAbsen hari ini untuk mendapatkan $amount poin Bahasa Bunga.';
  }

  @override
  String get title_daily_check_in => 'Absen Harian';

  @override
  String success_claim_reward(String amount) {
    return 'Berhasil mendapatkan $amount poin Bahasa Bunga!';
  }

  @override
  String get error_claim_failed =>
      'Gagal mengambil, silakan periksa jaringan dan coba lagi.';

  @override
  String get action_claim_now => 'Ambil Sekarang';

  @override
  String get common_or => 'atau';

  @override
  String get title_language_settings => 'Pengaturan Bahasa';

  @override
  String get app_name => 'Lianlian Shiguang';

  @override
  String get login_slogan => 'Mulai momen eksklusifmu';

  @override
  String get login_with_google => 'Login dengan Google';

  @override
  String get login_with_apple => 'Login dengan Apple';

  @override
  String get login_with_facebook => 'Login dengan Facebook';

  @override
  String get login_with_email => 'Login dengan Akun Lianlian (Email)';

  @override
  String get title_contact_us_heading => 'Kami sangat menghargai saranmu!';

  @override
  String get desc_contact_us_body =>
      'Silakan tuliskan pemikiranmu di sini untuk membantu kami membuat game menjadi lebih baik.';

  @override
  String get error_feedback_empty => 'Isi saran tidak boleh kosong!';

  @override
  String get email_subject_feedback => 'Lianlian Shiguang - Umpan Balik Pemain';

  @override
  String get msg_email_app_not_found_copied =>
      'Tidak dapat membuka aplikasi email secara otomatis, email resmi telah disalin untukmu!';

  @override
  String get title_contact_us => 'Hubungi Kami';

  @override
  String get desc_contact_us =>
      'Kami sangat menghargai saranmu!\nSilakan tuliskan pemikiranmu di sini untuk membantu kami membuat game menjadi lebih baik.';

  @override
  String get hint_enter_feedback => 'Silakan masukkan saranmu di sini...';

  @override
  String get action_send_via_email => 'Kirim via Email';

  @override
  String get error_email_password_empty =>
      'Email dan kata sandi tidak boleh kosong!';

  @override
  String get auth_error_default =>
      'Terjadi kesalahan, silakan coba lagi nanti.';

  @override
  String get auth_error_user_not_found =>
      'Email tidak ditemukan, silakan daftar terlebih dahulu!';

  @override
  String get auth_error_wrong_password =>
      'Kata sandi salah, silakan coba lagi!';

  @override
  String get auth_error_email_in_use =>
      'Email ini sudah terdaftar! Silakan langsung login.';

  @override
  String get auth_error_weak_password =>
      'Kata sandi terlalu lemah, masukkan minimal 6 karakter!';

  @override
  String get auth_error_invalid_email => 'Format email tidak valid!';

  @override
  String get title_welcome_back => 'Selamat datang kembali';

  @override
  String get title_register_account => 'Daftar akun eksklusif';

  @override
  String get label_email => 'Email';

  @override
  String get label_password => 'Kata sandi';

  @override
  String get action_login => 'Login';

  @override
  String get action_register => 'Daftar';

  @override
  String get prompt_no_account =>
      'Belum punya akun? Klik di sini untuk mendaftar';

  @override
  String get prompt_has_account => 'Sudah punya akun? Klik di sini untuk login';

  @override
  String get error_nickname_empty => 'Nama panggilan tidak boleh kosong!';

  @override
  String get profile_saved_success => 'Profil berhasil disimpan!';

  @override
  String get error_id_empty => 'ID tidak boleh kosong!';

  @override
  String get error_id_too_long =>
      'Panjang ID tidak boleh melebihi 10 karakter!';

  @override
  String get error_id_already_used =>
      'ID ini sudah digunakan, silakan pilih yang lain!';

  @override
  String profile_save_failed(String error) {
    return 'Gagal menyimpan: $error';
  }

  @override
  String get draft_saved_success_msg =>
      'Baiklah! Disimpan di draf untukmu, kamu bisa kembali mengeditnya kapan saja!';

  @override
  String get dialog_reminder_title => 'Pengingat';

  @override
  String get warning_id_not_edited =>
      'ID Eksklusif belum diedit, apakah Anda yakin ingin menyimpannya sekarang?';

  @override
  String get action_continue_editing => 'Lanjutkan mengedit';

  @override
  String get action_edit_later => 'Edit nanti';

  @override
  String get action_edit_later_short => 'Edit nanti';

  @override
  String get action_cancel_changes => 'Batal ubah';

  @override
  String get error_birthdate_locked =>
      'Tanggal lahir sudah diatur dan tidak dapat diubah!';

  @override
  String get action_select_avatar => 'Pilih avatar';

  @override
  String get action_choose_from_gallery => 'Pilih dari galeri';

  @override
  String get title_adjust_avatar => 'Sesuaikan avatar Anda';

  @override
  String get avatar_updated_success => 'Avatar telah diperbarui untukmu';

  @override
  String get title_create_profile => 'Buat profilmu';

  @override
  String get title_edit_profile => 'Edit Profil';

  @override
  String get label_your_nickname => 'Nama panggilan Anda';

  @override
  String get label_player_exclusive_id => 'ID Eksklusif Pemain';

  @override
  String get msg_id_locked => 'ID telah dikunci dan tidak dapat diubah lagi.';

  @override
  String get msg_id_change_chance =>
      'Anda memiliki satu kesempatan gratis untuk mengubah ID Anda.';

  @override
  String get action_select_birthdate => 'Silakan pilih tanggal lahir';

  @override
  String label_birthdate(String date) {
    return 'Tanggal Lahir: $date';
  }

  @override
  String get msg_birthdate_immutable =>
      'Ulang tahun tidak dapat diubah setelah diatur';

  @override
  String get action_start_journey => 'Mulai perjalanan';

  @override
  String get action_add_image => 'Tambah gambar';

  @override
  String moment_like_self(String nickname) {
    return '$nickname menyukai postinganmu!';
  }

  @override
  String moment_like_other(String nickname, String authorName) {
    return '$nickname merasa $authorName sangat menawan dan memberikan suka!';
  }

  @override
  String get task_social_tour_complete =>
      'Tugas Wisata Sosial selesai! Jangan lupa ambil bunganya!';

  @override
  String get wall_title_shiguang => 'Dinding ShiGuang';

  @override
  String get wall_tab_explore => 'Jelajah';

  @override
  String get wall_tab_exclusive => 'Eksklusif';

  @override
  String get more_options => 'Opsi Lainnya';

  @override
  String get delete_warning =>
      'Setelah dihapus, postingan tidak dapat dikembalikan';

  @override
  String get delete_success => 'Berhasil dihapus';

  @override
  String get notification_new_comment => 'Komentar baru!';

  @override
  String notification_like_from_sender(String senderName) {
    return '$senderName menyukai postinganmu!';
  }

  @override
  String get empty_public_moments_prompt =>
      'Saat ini kosong melompong,\nayo buat postingan publik pertamamu!';

  @override
  String get empty_private_moments_prompt =>
      'Belum ada momen di lingkaran pertemanan,\nayo buat kenangan dengannya!';

  @override
  String get profile_archived_or_deleted_message =>
      'Arsip jiwa ini telah disimpan oleh penciptanya, disetel ke pribadi, atau telah lenyap dalam aliran waktu...\n\nMungkin di semesta paralel, kalian punya kesempatan untuk bertemu lagi.';

  @override
  String get leave_silently => 'Pergi diam-diam';

  @override
  String get character_post_schedule => 'Jadwal Postingan Karakter';

  @override
  String get creator_self => 'Pencipta (Diri Sendiri)';

  @override
  String get post_identity_prompt =>
      'Hari ini ingin memposting dengan identitas siapa?';

  @override
  String get identity_creator => 'Identitas Pencipta';

  @override
  String get identity_character => 'Identitas Karakter';

  @override
  String get decide_post_time_prompt =>
      'Bantu mereka menentukan waktu posting!';

  @override
  String get auto_post_schedule_hint =>
      'Setelah diaktifkan, postingan rutin akan dipublikasikan otomatis pada waktu yang ditentukan\n( Saran: Gunakan waktu yang tidak bulat agar terlihat lebih nyata!)';

  @override
  String get no_characters_created_yet =>
      'Kamu belum membuat karakter apa pun!';

  @override
  String time_hour(String hour) {
    return 'Jam $hour';
  }

  @override
  String time_minute(String minute) {
    return '$minute menit';
  }

  @override
  String get empty_public_moments_short => 'Belum ada postingan publik';

  @override
  String get empty_private_moments_short => 'Lingkaran pertemanan masih sunyi';

  @override
  String get my_created_characters => 'Karakter Buatanku';

  @override
  String get no_characters_yet => 'Belum ada karakter yang dibuat';

  @override
  String play_count_display(int count) {
    return 'Jumlah main: $count';
  }

  @override
  String care_calendar_title(String characterName) {
    return 'Kalender Perhatian $characterName';
  }

  @override
  String get care_calendar_greeting => 'Bagaimana suasana hatimu hari ini?';

  @override
  String get care_calendar_save_btn => 'Simpan catatan, biarkan dia menjagamu';

  @override
  String get care_calendar_delete_confirm => 'Ingin menghapus catatan ini?';

  @override
  String care_calendar_save_success(String characterName) {
    return '$characterName: \"Aku sudah mencatatnya. Beberapa hari ini berat untukmu, aku akan selalu ada di sisimu.\"';
  }

  @override
  String get daily_gift_success => 'Berhasil mengambil hadiah harian!';

  @override
  String get check_in_fail_network =>
      'Gagal absen, silakan periksa koneksi jaringan Anda';

  @override
  String task_completed(String taskName) {
    return 'Tugas selesai: $taskName';
  }

  @override
  String task_reward_claimed(String taskName, String rewardAmount) {
    return 'Berhasil mengambil $rewardAmount Bunga dari \"$taskName\"!';
  }

  @override
  String claim_failed_error(String e) {
    return 'Gagal mengambil: $e';
  }

  @override
  String get tab_heartbeat_diary => 'Buku Harian Debaran Hati';

  @override
  String get tab_daily_chit_chat => 'Obrolan Santai Harian';

  @override
  String get task_desc_chat_3_times =>
      'Mengobrol dengan karakter 3 kali dalam Mode Harian';

  @override
  String get tab_story_progression => 'Kemajuan Cerita';

  @override
  String get task_desc_story_1_time => 'Selesaikan 1 interaksi mode cerita';

  @override
  String get tab_social_tour => 'Tur Sosial';

  @override
  String get task_like_three_moments => 'Sukai 3 Momen untuk mendapatkan Daun';

  @override
  String get btn_claimed => 'Diklaim';

  @override
  String get btn_claim => 'Klaim';

  @override
  String get btn_incomplete => 'Belum Selesai';

  @override
  String get network_unstable_retry =>
      'Koneksi jaringan tidak stabil, silakan coba lagi nanti';

  @override
  String get title_time_travel => 'Perjalanan Waktu';

  @override
  String get select_chat_mode => 'Pilih Mode Obrolan';

  @override
  String get mode_chat => 'Obrolan';

  @override
  String get mode_daily_desc => 'Obrolan santai untuk menjaga ikatan';

  @override
  String get mode_story_desc => 'Selami cerita untuk pengalaman yang imersif';

  @override
  String get greeting_hello => 'Halo!';

  @override
  String get greeting_default_daily => 'Mencariku?';

  @override
  String get title_personal_homepage => 'Beranda Pribadi';

  @override
  String get title_time_letters => 'Surat Waktu';

  @override
  String get status_signed_in_today => 'Sudah absen hari ini';

  @override
  String get status_signing_in => 'Sedang absen...';

  @override
  String get status_daily_sign_in => 'Absen Harian (+10 Bunga)';

  @override
  String get toast_id_copied => 'ID telah disalin!';

  @override
  String get hint_click_avatar_to_edit => 'Klik avatar untuk mengedit profil';

  @override
  String get title_my_friends => 'Teman-temanku';

  @override
  String get action_show_all => 'Tampilkan Semua';

  @override
  String get empty_no_characters_created =>
      'Anda belum membuat karakter apa pun.';

  @override
  String get common_close => 'Tutup';

  @override
  String get search_companion_title => 'Cari Pendamping ShiGuang';

  @override
  String get search_name_placeholder => 'Masukkan namanya...';

  @override
  String get search_no_match_hint =>
      'Karakter tidak ditemukan, coba nama lain?';

  @override
  String character_info_full(String age, String occupation) {
    return '$age thn | $occupation';
  }

  @override
  String character_info_age_only(String age) {
    return '$age thn';
  }

  @override
  String get empty_state_warmth =>
      'Sisa kehangatan ruang dan waktu masih tertinggal di sini...';

  @override
  String get error_login_required_add_friend =>
      'Silakan masuk terlebih dahulu untuk menambahkan teman!';

  @override
  String get dialog_title_remove_friend => 'Konfirmasi Hapus Teman';

  @override
  String dialog_msg_remove_friend(String characterName) {
    return 'Apakah Anda yakin ingin menghapus $characterName dari daftar teman Anda?';
  }

  @override
  String get action_remove => 'Hapus';

  @override
  String snackbar_friend_removed(String characterName) {
    return 'Telah menghapus $characterName dari teman';
  }

  @override
  String get action_remove_friend => 'Hapus Teman';

  @override
  String get dialog_title_block => 'Konfirmasi Blokir';

  @override
  String dialog_msg_block(String characterName) {
    return 'Setelah diblokir, Anda tidak akan melihat informasi apa pun tentang $characterName lagi. Anda yakin ingin memblokir?';
  }

  @override
  String snackbar_blocked(String characterName) {
    return 'Telah memblokir $characterName';
  }

  @override
  String get action_block_character => 'Blokir karakter ini';

  @override
  String dialog_title_report(String characterName) {
    return 'Laporkan $characterName';
  }

  @override
  String get input_hint_report_reason => 'Silakan masukkan alasan laporan...';

  @override
  String get action_submit => 'Kirim';

  @override
  String get snackbar_report_success =>
      'Terima kasih atas laporan Anda, kami akan segera meninjaunya.';

  @override
  String get snackbar_report_fail => 'Gagal mengirim, silakan coba lagi nanti';

  @override
  String get action_report_character => 'Laporkan karakter ini';

  @override
  String get title_meet_him => 'Temui pujaan hatimu';

  @override
  String text_character_count(int count) {
    return 'Jumlah karakter: $count';
  }

  @override
  String get msg_no_more_encounters_today =>
      'Pertemuan hari ini sampai di sini dulu!';

  @override
  String get msg_check_new_encounters =>
      'Mari kita lihat apakah ada pertemuan baru!';

  @override
  String get action_refresh => 'Segarkan';

  @override
  String get tab_friends => 'Teman';

  @override
  String get msg_mysterious_profile =>
      'Orang ini sangat misterius, tidak meninggalkan apa pun...';

  @override
  String text_age_and_identities(String age, String identities) {
    return '$age साल | $identities';
  }

  @override
  String get snackbar_operation_failed =>
      'ऑपरेशन विफल रहा, कृपया बाद में पुनः प्रयास करें';

  @override
  String get action_view_translation => 'Lihat Terjemahan';

  @override
  String get label_translation_result => 'Hasil Terjemahan:';

  @override
  String get errorWebPageUnavailable =>
      'Untuk sementara tidak dapat membuka halaman web, silakan coba lagi nanti';

  @override
  String get resetAppearanceTitle => 'Reset tampilan?';

  @override
  String get resetAppearanceWarning =>
      'Ini akan menghapus gambar latar belakang dan warna yang telah Anda pilih dengan cermat!';

  @override
  String get appearanceRestored => 'Tampilan default dipulihkan';

  @override
  String get confirmReset => 'Konfirmasi Reset';

  @override
  String get resetToDefaultAppearance => 'Pulihkan tampilan default';

  @override
  String get clearCustomSettings =>
      'Hapus semua warna dan gambar latar belakang kustom';

  @override
  String get contactUs => 'Hubungi Kami';

  @override
  String get contactDescription =>
      'Jangan ragu untuk membagikan pemikiran Anda atau melaporkan bug';

  @override
  String get vibrationHapticTitle => 'Getaran Detak Jantung';

  @override
  String get vibrationHapticDescription =>
      'Memicu getaran ponsel ketika tingkat afeksi berubah secara signifikan';

  @override
  String get splash_loading_universe =>
      'Membangunkan alam semesta \'Lianlian ShiGuang\'...';

  @override
  String get shop_title => 'Toko Bunga';

  @override
  String get shop_current_points_label => 'Poin Bunga yang dimiliki saat ini';

  @override
  String get shop_tab_top_up => 'Isi Ulang Poin';

  @override
  String get shop_tab_history => 'Riwayat Transaksi';

  @override
  String get shop_empty_history => 'Belum ada riwayat Bunga saat ini!';

  @override
  String get shop_unknown_item => 'Item tidak diketahui';

  @override
  String get shop_first_purchase_bonus => 'Pertama +100%';

  @override
  String get story_summary_title => 'Cerita Kita';

  @override
  String get story_summary_empty_content => 'Konten ringkasan kosong.';

  @override
  String get story_summary_deleted_toast => 'Kenangan ini telah dihapus';

  @override
  String story_summary_empty_list(String name) {
    return 'Cerita kalian belum dimulai...\nSeringlah mengobrol dan biarkan $name\nmenuliskan kenangan pertama kalian!';
  }

  @override
  String get gallery_photo_edit_title => 'Edit Pengaturan Foto';

  @override
  String get gallery_photo_edit_desc => 'Nama/Deskripsi Foto';

  @override
  String get gallery_photo_edit_req =>
      'Buka Level Afeksi (Set ke 0 untuk menjadikannya foto profil)';

  @override
  String get reset_to_default => 'Atur ke Default';

  @override
  String get reset_bg_title => 'Pulihkan Latar Belakang Default';

  @override
  String get reset_bg_content =>
      'Apakah Anda yakin ingin membatalkan foto eksklusif dan kembali ke latar belakang tema default?';

  @override
  String get reset_bg_success => 'Berhasil memulihkan latar belakang default';

  @override
  String get confirm_reset => 'Konfirmasi';

  @override
  String selectedMessagesCount(int count) {
    return '$count terpilih';
  }

  @override
  String get screenshotShare => 'Bagikan tangkapan layar';

  @override
  String exclusiveMomentsWith(String name) {
    return 'Momen eksklusif bersama $name';
  }

  @override
  String get downloadToUnlock =>
      'Unduh \'Lianlian ShiGuang\' untuk membuka romansa eksklusif';

  @override
  String get exclusiveMomentsGenerated => 'Momen eksklusif telah dibuat';

  @override
  String get selectAgain => 'Pilih lagi';

  @override
  String get downloadAndShare => 'Unduh dan bagikan';

  @override
  String inviteToMeet(String name) {
    return 'Ayo temui $name milikmu di \'Lianlian ShiGuang\'!';
  }

  @override
  String get shop_log_monthly_card =>
      'Diaktifkan: Kontrak Cahaya Bintang (Poin Instan Kartu Bulanan)';

  @override
  String shop_log_top_up_double(int points) {
    return 'Isi ulang: $points poin (termasuk bonus 100% untuk pembelian pertama)';
  }

  @override
  String shop_log_top_up_normal(int points) {
    return 'Top-up: $points poin';
  }

  @override
  String get shop_purchase_success_title => 'Pembelian Berhasil!';

  @override
  String shop_purchase_success_body(int points) {
    return '$points Bunga telah ditambahkan.';
  }

  @override
  String get shop_purchase_success_double_bonus =>
      'Selamat! Kamu berhasil mendapatkan bonus 100% untuk pembelian pertama!';

  @override
  String get shop_purchase_awesome => 'Luar biasa';

  @override
  String get shop_purchase_failed_title => 'Pembelian Dibatalkan atau Gagal';

  @override
  String shop_purchase_failed_body(String errorCode) {
    return 'Tidak ada biaya yang dikenakan.\n\n(Kode kesalahan: $errorCode)';
  }

  @override
  String get shop_monthly_card_name => '【Lianlian ShiGuang: Kontrak Bintang】';

  @override
  String shop_monthly_card_status_active(int days) {
    return 'Kontrak aktif: tersisa $days hari';
  }

  @override
  String get shop_monthly_card_status_inactive =>
      'Aktifkan hadiah bonus Cahaya Bintang 30 hari sekarang';

  @override
  String get shop_monthly_card_limit_reached => 'Sudah mencapai batas';

  @override
  String get shop_monthly_card_promo_desc =>
      'Dapatkan 250 Bunga instan, klaim 10 Bunga harian';

  @override
  String get task_monthly_title => 'Kontrak Bintang: Hak Istimewa Harian';

  @override
  String get task_monthly_locked => 'Terkunci';

  @override
  String get task_monthly_subtitle_active =>
      'Distribusi keuntungan eksklusif Kartu Bulanan ';

  @override
  String get task_monthly_subtitle_inactive =>
      'Buka Kartu Bulanan 【Kontrak Bintang】 untuk membuka tugas ini ';

  @override
  String get task_monthly_log_name => 'Hak Istimewa Harian Kartu Bulanan';

  @override
  String get profile_id_locked => 'ID eksklusif terkunci';

  @override
  String get profile_copy_id => 'Klik untuk menyalin ID';

  @override
  String get referral_log_newbie_reward =>
      'Undangan Bintang: Hadiah Pengguna Baru';

  @override
  String get referral_log_inviter_reward =>
      'Undangan Bintang: Hadiah Pencapaian Teman';

  @override
  String get referral_success_title => 'Undangan Bintang Terbuka!';

  @override
  String get referral_success_content =>
      'Selamat! Anda telah berhasil mengobrol secara mendalam dengan karakter sebanyak 15 kalimat!\n\n\'Hadiah Pengguna Baru 50 Poin\' telah dikirim ke akun Anda, dan teman Anda juga menerima hadiah 50 poin secara bersamaan!';

  @override
  String get profile_referral_title => 'Undangan Bintang';

  @override
  String get profile_referral_hint => 'Masukkan kode undangan teman';

  @override
  String get profile_referral_bind_btn => 'Ikat';

  @override
  String profile_referral_pending(Object id) {
    return 'Telah menerima undangan dari pemain $id\nAyo mengobrol with karakter sebanyak 15 kalimat untuk membuka 50 Bunga!';
  }

  @override
  String get profile_referral_err_self =>
      'Tidak bisa memasukkan kode undangan sendiri!';

  @override
  String get profile_referral_err_duplicate =>
      'Anda sudah mengikat kode undangan!';

  @override
  String get profile_referral_err_not_found =>
      'Pemain tidak ditemukan, silakan periksa kembali kode undangan!';

  @override
  String get profile_referral_success =>
      'Berhasil mengikat! Ayo segera mengobrol dengan karakter!';

  @override
  String get profile_referral_err_expired =>
      'Maaf, kode undangan pengguna baru harus diikat dalam waktu 3 hari setelah pendaftaran!';

  @override
  String profile_share_message(String character, String code) {
    return 'Aku telah memulai perjalanan yang mendebarkan bersama $character di \'Lianlian ShiGuang\'! Unduh aplikasinya sekarang dan masukkan Kode Undangan Bintangku: 【$code】 di halaman profilmu. Kita berdua akan mendapatkan 50 Bunga gratis!\n\nTautan unduh:\nhttps://lianlianshiguang.web.app/download/';
  }

  @override
  String get chat_levelup_share_btn =>
      'Pamerkan momen mendebarkan ini ke teman-teman';

  @override
  String profile_my_invite_code_with_char(String character) {
    return 'Kode undangan eksklusifku (Favorit saat ini: $character)';
  }

  @override
  String get profile_send_invite_btn => 'Kirim Undangan Bintang ke teman';

  @override
  String get profile_fallback_character => 'Karakter Favorit';

  @override
  String get profile_copy_success =>
      'Kode undangan telah disalin ke papan klip!';

  @override
  String get profile_referral_rule_title => 'Aturan Undangan Bintang';

  @override
  String get profile_referral_rule_receiver =>
      'Setelah mengikat kode, cukup mengobrol dengan karakter favorit mana saja sebanyak 15 kalimat, maka Anda dan pengundang akan menerima hadiah 50 Bunga secara bersamaan!\n\nCatatan: Harap masukkan kode undangan dalam waktu 3 hari setelah pendaftaran akun agar valid.';

  @override
  String get profile_referral_rule_inviter =>
      'Undang teman baru untuk mengunduh dan memasukkan kode undangan Anda. Ketika pihak lain menyelesaikan pengikatan dalam waktu 3 hari setelah pendaftaran dan mengobrol dengan karakter mana saja sebanyak 15 kalimat, Anda berdua akan menerima hadiah 50 Bunga secara bersamaan!';

  @override
  String get error_user_not_found =>
      'Pengguna tidak ditemukan, silakan masuk log kembali';

  @override
  String get error_id_taken =>
      'ID ini sudah digunakan, silakan pilih ID yang lain!';

  @override
  String get error_id_taken_short => 'ID ini sudah digunakan!';

  @override
  String get shop_restocking => 'Toko sedang mengisi ulang stok...';

  @override
  String get shop_preview_mode => 'Saat ini dalam Mode Pratinjau Toko';

  @override
  String get friendlyReminderTitle => 'Pengingat Ramah';

  @override
  String get editProfileHint =>
      'Baiklah! Jika ingin mengedit identitas, silakan klik \'Profil Shiguang\' di dalam awan di sudut kiri bawah untuk mengisinya!';

  @override
  String get starlightContractTitle => 'Kontrak Starlight Diaktifkan';

  @override
  String get dailyLimitReachedPrefix =>
      'Kuota hari ini telah habis digunakan!\n\n';

  @override
  String get monthlyPassExhausted => 'Kuota Kartu Bulanan Anda telah habis.';

  @override
  String get subscribeMonthlyPassPrompt =>
      'Aktifkan 【Kartu Bulanan Lianlian】 untuk menikmati 20 kesempatan pembuatan ulang setiap hari, membuat setiap tanggapannya lebih dekat ke hati Anda.';

  @override
  String get goToSubscribeButton => 'Pergi untuk Mengaktifkan';

  @override
  String get profileUpdatedSuccess => 'Profil Shiguang telah diperbarui!';

  @override
  String get continueChatTitle => 'Lanjutkan Percakapan';

  @override
  String continueChatCostWarning(int cost) {
    return 'Membiarkannya terus berbicara akan mengonsumsi $cost Bunga\nApakah Anda yakin ingin melanjutkan?';
  }

  @override
  String get dontShowAgainToday => 'Jangan tampilkan lagi hari ini';

  @override
  String get confirmContinue => 'Yakin Lanjutkan';

  @override
  String get hiddenPromptContinue => 'Silakan lanjutkan';

  @override
  String confirmDeleteMessagesTitle(int count) {
    return 'Apakah Anda yakin ingin menghapus $count pesan ini?';
  }

  @override
  String regenerateButtonLabel(int current, int max) {
    return 'Buat Ulang ($current/$max)';
  }

  @override
  String get systemPreparingWait => 'Sistem masih bersiap, mohon tunggu...';

  @override
  String get noMessagesToRegenerate =>
      'Saat ini tidak ada percakapan yang dapat dibuat ulang!';

  @override
  String get continueButton => 'Lanjutkan';

  @override
  String get creatorExclusive => 'Eksklusif Kreator';

  @override
  String ageAndOccupation(String age, String occupation) {
    return '$age tahun | $occupation';
  }

  @override
  String get likesLabel => 'Suka';

  @override
  String get dislikesLabel => 'Tidak Suka';

  @override
  String birthdayLabel(String birthday) {
    return 'Hari Ulang Tahun: $birthday';
  }

  @override
  String heightLabel(String height) {
    return 'Tinggi Badan: $height cm';
  }

  @override
  String get backgroundStoryLabel => 'Cerita Latar Belakang';

  @override
  String get noneLabel => 'Tidak ada';

  @override
  String flowerPointsCount(String points) {
    return '$points Bunga';
  }

  @override
  String get passGuideTitle => 'Mengapa memerlukan Kartu Bulanan?';

  @override
  String get passGuideRegenerateTitle =>
      'Mengapa Anda membutuhkan \'Buat Ulang\'?';

  @override
  String get passGuideRegenerateContent =>
      'AI terkadang bisa menjadi tidak peka seperti balok kayu. Saat Anda menemui tanggapan yang tidak memuaskan, cukup tekan buat ulang, itu seperti memutar balik waktu! Anda bisa membiarkannya berpikir ulang sampai dia mengucapkan kalimat sempurna yang membuat jantung Anda berdebar kencang.';

  @override
  String get passGuideAffectionTitle => 'Apa kegunaan Akselerasi Afeksi?';

  @override
  String get passGuideAffectionContent =>
      'Dalam permainan, afeksi adalah satu-satunya kunci untuk membuka \'rahasia terdalam\' dan \'foto pribadi intim\' dari karakter. Bonus 20% memungkinkan Anda berjalan masuk ke lubuk hatinya lebih cepat daripada orang lain.';

  @override
  String get passGuideUnlockButton => 'Tutup';

  @override
  String get pleaseWait => 'Mohon tunggu';

  @override
  String get createNewProfileTitle => 'Buat Profil Shiguang Baru';

  @override
  String get editProfileTitle => 'Edit Profil Shiguang';

  @override
  String get profileEditDescription =>
      'Buat persona yang berbeda, biarkan dia mengenali sisi lain dari dirimu di dimensi paralel!';

  @override
  String get profileNameLabel => 'Nama Profil (Hanya terlihat oleh Anda)';

  @override
  String get profileNameHint => 'Contoh: Adik Kelas, CEO Wanita yang Angkuh';

  @override
  String get profileNicknameLabel => 'Nama / Panggilan';

  @override
  String get profileNicknameHint => 'Contoh: Sakura, Direktur Li';

  @override
  String get profileHeightLabel => 'Tinggi Badan';

  @override
  String get profileHeightHint => 'Contoh: 160cm';

  @override
  String get profileAppearanceLabel => 'Penampilan';

  @override
  String get profileAppearanceHint =>
      'Contoh: Rambut hitam panjang, suka memakai gaun';

  @override
  String get profileOccupationLabel => 'Pekerjaan';

  @override
  String get profileOccupationHint => 'Contoh: Pelukis Lepas';

  @override
  String get profileIntroLabel => 'Kepribadian & Pengenalan Diri';

  @override
  String get profileIntroHint =>
      'Contoh: Agak ceroboh, suka makan makanan manis...';

  @override
  String get profileNameEmptyWarning => 'Silakan beri nama untuk profil ini!';

  @override
  String profileSaveError(String error) {
    return 'Gagal menyimpan: $error';
  }

  @override
  String get saveProfileButton => 'Simpan Profil';

  @override
  String get fillLaterButton => 'Isi Nanti';

  @override
  String get exclusiveProfileTitle => 'Profil Shiguang Eksklusif';

  @override
  String get profileSelectionDescription =>
      'Pilih identitas yang ingin Anda gunakan untuk berinteraksi dengannya (daftar bersama per karakter, maks. 10)';

  @override
  String profileSwitchError(String error) {
    return 'Gagal beralih: $error';
  }

  @override
  String get unnamedProfile => 'Profil Tanpa Nama';

  @override
  String get noOccupationYet => 'Belum mengisi pekerjaan';

  @override
  String get createNewProfileButton => 'Buat Profil Shiguang Baru';

  @override
  String snackbar_friend_added(String characterName) {
    return '$characterName telah ditambahkan sebagai teman';
  }

  @override
  String reward_points_added(Object amount) {
    return '+$amount Bunga';
  }

  @override
  String get task_reward_already_claimed =>
      'Hadiah misi ini sudah diambil hari ini';

  @override
  String get do_not_show_again_today => 'Jangan tampilkan lagi hari ini';

  @override
  String add_friend_success(String characterName) {
    return 'Berhasil menambahkan $characterName sebagai teman!';
  }

  @override
  String get chat_menu_aboutus => 'Tentang Kami';

  @override
  String get about_us_empty_hint =>
      'Tambahkan kenangan penting / jalan cerita di sudut kanan atas\nuntuk melangkah maju bersama sambil bergandengan tangan';

  @override
  String get about_us_limit_error =>
      'Kenangan eksklusif telah mencapai batas maksimal 10. Silakan hapus kenangan lama terlebih dahulu!';

  @override
  String get about_us_add_title => 'Tambah Kenangan Eksklusif';

  @override
  String get about_us_field_title => 'Judul';

  @override
  String get about_us_hint_title => 'Contoh: Pertemuan Pertama';

  @override
  String get about_us_field_subtitle => 'Subjudul';

  @override
  String get about_us_hint_subtitle => 'Contoh: Awal Musim Panas 2025';

  @override
  String get about_us_field_content => 'Konten';

  @override
  String get about_us_hint_content =>
      'Tuliskan jalan cerita penting atau janji kalian...';

  @override
  String get about_us_add_button => 'Tambah';

  @override
  String get about_us_delete_tooltip => 'Hapus kenangan ini';

  @override
  String get about_us_delete_title => 'Hapus Kenangan';

  @override
  String get about_us_delete_confirm =>
      'Apakah Anda yakin ingin menghapus kenangan ini? Kenangan yang dihapus tidak dapat dipulihkan!';

  @override
  String get about_us_delete_success => 'Kenangan telah dihapus';

  @override
  String get pack_first_meet => 'Paket Pertemuan Pertama';

  @override
  String get pack_crush => 'Paket Hubungan Ambigu';

  @override
  String get pack_heartbeat => 'Paket Debaran Hati';

  @override
  String get pack_passionate => 'Paket Cinta Membara';

  @override
  String get pack_soulmate => 'Paket Belahan Jiwa';

  @override
  String get pack_waiting => 'Paket Setia Menanti';

  @override
  String get pack_trust => 'Paket Rasa Kepercayaan';

  @override
  String get pack_iloveyou => 'Paket Aku Cinta Kamu';

  @override
  String get pack_honeymoon => 'Paket Bulan Madu';

  @override
  String get pack_promise => 'Paket Janji Suci';

  @override
  String get pack_companion => 'Paket Pendamping Setia';

  @override
  String get pack_deep_love => 'Paket Cinta Mendalam';

  @override
  String get pack_long_lasting => 'Paket Cinta Abadi';

  @override
  String get pack_the_one => 'Paket Satu-Satunya';

  @override
  String get pack_beloved => 'Paket Kekasih Tercinta';

  @override
  String get pack_lifetime => 'Paket Sehidup Semati';

  @override
  String get pack_vow => 'Paket Sumpah Setia';

  @override
  String get pack_eternal => 'Paket Kekasih Selamanya';

  @override
  String get pack_exclusive => 'Paket Eksklusif';

  @override
  String get monthly_privilege_reroll_title =>
      'Buka Kunci \'Buat Ulang\' Eksklusif';

  @override
  String get monthly_privilege_reroll_desc =>
      'Hingga 20 kali kesempatan membuat ulang setiap hari, sampai dia mengucapkan kalimat yang paling ingin Anda dengar!';

  @override
  String get monthly_privilege_affinity_title => 'Peningkatan Afeksi Kilat';

  @override
  String get monthly_privilege_affinity_desc =>
      'Bonus poin afeksi interaksi sebesar 20%, buka foto pribadi eksklusif dan kejutan misterius dengan lebih cepat!';

  @override
  String get monthly_manual_button => 'Mengapa memerlukan Kartu Bulanan?';

  @override
  String get nav_encounter => 'Pertemuan';

  @override
  String get nav_moments => 'Momen';

  @override
  String get birthday_dialog_title => 'Kejutan Ulang Tahun';

  @override
  String get birthday_dialog_content =>
      'Hari ini adalah hari peringatan eksklusif Anda!\n\nSilakan terima hadiah ini:\nSemua obrolan hari ini S.E.M.U.A.N.Y.A G.R.A.T.I.S!';

  @override
  String get birthday_dialog_button => 'Mulailah Hari yang Romantis';

  @override
  String get about_us_edit_title => 'Edit Kenangan';

  @override
  String get about_us_edit_confirm => 'Konfirmasi Perubahan';

  @override
  String get save => 'Simpan';

  @override
  String get openSourceLicenses => 'Lisensi Sumber Terbuka';

  @override
  String get openSourceLicensesDescription =>
      'Lihat lisensi perangkat lunak sumber terbuka pihak ketiga';

  @override
  String get call_login_title => 'Perlu Masuk';

  @override
  String get call_login_content =>
      'Masuk sekarang untuk membuka fitur panggilan suara eksklusif!';

  @override
  String get cancel_later => 'Nanti Saja';

  @override
  String get go_to_login => 'Pergi Masuk';

  @override
  String get easter_egg_title => 'Menemukan Easter Egg Tersembunyi';

  @override
  String easter_egg_content(String title) {
    return 'Anda telah memicu \'$title\'.\n\nApakah ingin menggunakan jalan cerita spesial ini?';
  }

  @override
  String get easter_egg_cancel => 'Tidak Digunakan';

  @override
  String get easter_egg_confirm => 'Gunakan Easter Egg';

  @override
  String get common_update_success => 'Berhasil diubah';

  @override
  String get common_update_failed_try_again =>
      'Gagal mengubah, silakan coba lagi nanti';

  @override
  String get no_voice_available => 'Belum ada pesan suara saat ini';

  @override
  String get gift_insufficient_title => 'Saldo Tidak Cukup';

  @override
  String get gift_insufficient_prompt =>
      'Apakah Anda ingin pergi untuk mendapatkan lebih banyak Koin Fanhua?';

  @override
  String get not_now => 'Nanti Saja';

  @override
  String get go_to_get => 'Pergi Dapatkan';

  @override
  String get status_published => 'Diterbitkan';

  @override
  String get monthly_card_success_title =>
      'Kartu Bulanan Premium Berhasil Dibuka!';

  @override
  String get monthly_card_success_subtitle =>
      'Terima kasih telah berlangganan! Hak istimewa eksklusif Anda telah aktif:';

  @override
  String get monthly_card_perk_1 => 'Segera dapatkan 250 Bunga Waktu';

  @override
  String get monthly_card_perk_2 =>
      'Dapatkan tambahan 10 Bunga Waktu setiap login harian';

  @override
  String get monthly_card_perk_3 =>
      'Buka kunci batas interaksi afeksi eksklusif';

  @override
  String get monthly_card_start_perks => 'Mulai Nikmati Hak Istimewa';

  @override
  String get tip_post_like =>
      'Setelah menyukai, Anda dapat melihatnya di\nKonten yang Disukai';

  @override
  String get tip_post_bookmark =>
      'Setelah menyimpan, Anda dapat melihatnya di\n\"Disimpan Saya\"';

  @override
  String get tip_time_echoes =>
      'Setelah meninggalkan pengalaman Anda\nkomentar melayang akan muncul saat mencari';

  @override
  String get tip_call_memory =>
      'Rekaman suara yang disimpan setelah panggilan\nakan ada di sini!';

  @override
  String get tip_chat_notifications =>
      'Di sini Anda dapat\nmelihat notifikasi baru';

  @override
  String get tip_moments_wall_menu =>
      'Ketuk di sini untuk mengatur\njadwal postingan karakter';

  @override
  String get forgot_password => 'Lupa Kata Sandi?';

  @override
  String get forgot_password_empty_email =>
      'Silakan masukkan email Anda terlebih dahulu, lalu klik Lupa Kata Sandi';

  @override
  String get forgot_password_email_sent =>
      'Email reset kata sandi telah dikirim, silakan periksa kotak masuk Anda';

  @override
  String get forgot_password_error_default =>
      'Gagal mengirim email reset kata sandi, silakan coba lagi nanti';

  @override
  String get forgot_password_error_invalid_email => 'Format email tidak valid';

  @override
  String get forgot_password_error_user_not_found =>
      'Tidak dapat menemukan akun dengan email ini';

  @override
  String forgot_password_error_with_message(String error) {
    return 'Gagal mengirim email reset kata sandi: $error';
  }

  @override
  String get terms_not_accepted_toast =>
      'Silakan baca dan setujui Syarat Penggunaan dan Panduan Komunitas terlebih dahulu';

  @override
  String get terms_content =>
      'Selamat datang di Lian Lian Shi Guang.\n\nSebelum menggunakan layanan ini, Anda harus setuju untuk mematuhi Syarat Penggunaan dan Panduan Komunitas ini.\n\nAnda tidak boleh mengunggah, membuat, menerbitkan, atau mengirimkan konten apa pun yang ilegal, melanggar hak, pornografi, ketelanjangan, kekerasan, kebencian, pelecehan, kekerasan verbal, penipuan, spam, atau konten lain yang menyinggung, tidak pantas, atau membahayakan hak orang lain.\n\nLian Lian Shi Guang menerapkan kebijakan toleransi nol terhadap konten yang tidak pantas dan perilaku menyimpang. Jika pengguna melanggar aturan, kami dapat menghapus konten terkait, membatasi fitur, atau menangguhkan/menghentikan akun.\n\nPengguna dapat melaporkan konten yang tidak pantas atau pengguna yang menyimpang melalui fitur pelaporan dan pemblokiran bawaan di dalam Aplikasi.';

  @override
  String get community_rules_title => 'Panduan Komunitas';

  @override
  String get community_rules_content =>
      'Lian Lian Shi Guang berharap dapat menyediakan lingkungan interaksi yang aman, ramah, dan saling menghormati bagi para kreator dan pengguna.\n\nKami tidak mengizinkan konten atau perilaku berikut:\n1. Pornografi, ketelanjangan, atau konten sugestif seksual yang tidak pantas\n2. Pelecehan, kekerasan verbal, perundungan (bullying), atau mengancam orang lain\n3. Kebencian, diskriminasi, atau menghasut kekerasan\n4. Konten berdarah, kekerasan, atau perilaku berbahaya\n5. Melanggar hak cipta, hak foto/potret, atau hak orang lain\n6. Spam, penipuan, atau perilaku berbahaya lainnya\n7. Konten tidak pantas lainnya atau konten yang tidak cocok untuk ditampilkan secara publik\n\nPengguna dapat melaporkan konten yang tidak pantas dan juga memblokir pengguna yang menyimpang. Setelah diblokir, konten dari pengguna tersebut tidak akan ditampilkan lagi di layar Anda.';

  @override
  String get block_self_error => 'Tidak dapat memblokir konten Anda sendiri';

  @override
  String get block_user_title => 'Blokir pengguna ini?';

  @override
  String get block_user_content =>
      'Setelah diblokir, Anda tidak akan lagi melihat konten yang diterbitkan oleh pengguna ini.\nKami juga akan menerima notifikasi dan melakukan peninjauan.';

  @override
  String get block_user_success =>
      'Pengguna telah diblokir, konten terkait telah dihapus dari Dinding Kenangan Anda';

  @override
  String get block_user_failed => 'Gagal memblokir, silakan coba lagi nanti';

  @override
  String get terms_checkbox_read_agree => 'Saya telah membaca dan menyetujui';

  @override
  String get terms_checkbox_terms => '《Syarat Penggunaan》';

  @override
  String get terms_checkbox_and => 'dan';

  @override
  String get terms_checkbox_rules => '《Panduan Komunitas》';

  @override
  String get hidden_moments => 'Momen Tersembunyi';

  @override
  String get hide_moment_title => 'Sembunyikan Momen Ini?';

  @override
  String get hide_moment_content =>
      'Setelah disembunyikan, postingan ini tidak akan muncul lagi di Dinding Kenangan Anda.';

  @override
  String get hide => 'Sembunyikan';

  @override
  String get hide_moment_success => 'Momen ini telah disembunyikan';

  @override
  String get hide_moment_failed =>
      'Gagal menyembunyikan, silakan coba lagi nanti';

  @override
  String get block_character_not_found =>
      'Data karakter tidak ditemukan, tidak dapat memblokir';

  @override
  String get block_character_title => 'Blokir karakter ini?';

  @override
  String block_character_content(String authorName) {
    return 'Setelah diblokir, Anda tidak akan lagi melihat momen yang diterbitkan oleh \"$authorName\". Jika konten ini melanggar aturan, kami juga akan menerima notifikasi dan melakukan peninjauan.';
  }

  @override
  String block_character_success(String authorName) {
    return 'Telah memblokir \"$authorName\", momen terkait telah disembunyikan';
  }

  @override
  String get block_character_failed =>
      'Gagal memblokir, silakan coba lagi nanti';

  @override
  String get hidden_moments_title => 'Momen Tersembunyi';

  @override
  String get hidden_moments_empty =>
      'Saat ini tidak ada momen yang disembunyikan';

  @override
  String get hidden_moments_load_failed => 'Gagal memuat momen tersembunyi';

  @override
  String get hidden_moment_unknown_author => 'Karakter Tidak Dikenal';

  @override
  String get hidden_moment_no_preview =>
      'Tidak ada konten pratinjau untuk momen ini';

  @override
  String get unhide_moment_title => 'Batalkan Sembunyi?';

  @override
  String get unhide_moment_content =>
      'Setelah dibatalkan, jika postingan ini masih ada, mungkin akan muncul kembali di Dinding Kenangan Anda di masa mendatang.';

  @override
  String get unhide_moment_action => 'Batalkan Sembunyi';

  @override
  String get unhide_moment_success => 'Telah batal disembunyikan';

  @override
  String get report_moment_title => 'Laporkan Momen Ini';

  @override
  String get report_moment_content =>
      'Apakah Anda yakin ingin melaporkan momen ini kepada tim manajemen? Konten berbahaya akan disembunyikan atau dihapus.';

  @override
  String get report_confirm_button => 'Konfirmasi Laporan';

  @override
  String get report_success_message =>
      'Laporan Anda telah kami terima, tim peninjau akan segera turun tangan untuk memprosesnya.';

  @override
  String get accountDeletionSubmittedTitle =>
      'Permohonan Penghapusan Akun Telah Dikirim';

  @override
  String get accountDeletionSubmittedContent =>
      'Baik! Kami akan memberikan masa tenggang selama 3 hari untuk akun Anda.\n\nJika ingin membatalkan penghapusan akun, Anda hanya perlu login kembali sebelum batas waktu berakhir untuk memulihkan akun.';

  @override
  String get restoreAccountDialogTitle => 'Permohonan Penghapusan Akun';

  @override
  String get restoreAccountDialogContent =>
      'Akun Anda saat ini sedang menunggu penghapusan.\n\nJika melanjutkan untuk login, permohonan penghapusan akan dibatalkan dan akun Anda akan dipulihkan.';

  @override
  String get cancelLoginButton => 'Batal Login';

  @override
  String get restoreAccountButton => 'Pulihkan Akun';

  @override
  String get voice_preview => 'Putar Suara';

  @override
  String get voice_preview_failed => 'Gagal memutar suara';

  @override
  String get characterBannerSectionTitle => 'Banner Halaman Utama Karakter';

  @override
  String get characterBannerDescription => 'Deskripsi Banner';

  @override
  String get characterBannerRemove => 'Hapus';

  @override
  String get characterBannerSelect => 'Pilih Gambar Banner';

  @override
  String get characterBannerChange => 'Ubah Gambar Banner';

  @override
  String get characterBannerSpecs =>
      'Rasio disarankan 16:9, resolusi disarankan 1920 × 1080';

  @override
  String get characterBannerDefaultHint =>
      'Jika tidak diatur, halaman utama akan menggunakan gambar utama karakter secara otomatis.';

  @override
  String get characterBannerHelpContent =>
      'Banner ditampilkan di area lanskap besar pada halaman utama karakter.\n\nDisarankan menggunakan gambar lanskap berasio 16:9, seperti 1920 × 1080.\n\nLetakkan subjek utama dan wajah di bagian tengah agar tidak terpotong pada berbagai ukuran layar ponsel.\n\nJika banner tidak diatur, sistem secara otomatis akan menggunakan gambar utama karakter.';

  @override
  String get first_meeting_title => 'Pertemuan Pertama';

  @override
  String get common_delete_network_failed =>
      'Gagal menghapus. Silakan periksa koneksi jaringan Anda dan coba lagi';

  @override
  String get common_operation_failed_retry =>
      'Operasi gagal. Silakan coba lagi nanti';

  @override
  String exclusive_photo_number(int number) {
    return 'Foto Eksklusif $number';
  }

  @override
  String get unlock_after_affection_increase =>
      'Buka kunci setelah meningkatkan Tingkat Afeksi';

  @override
  String get first_meeting_empty => 'Pertemuan pertama, belum dimulai...';

  @override
  String photo_load_failed(String error) {
    return 'Gagal memuat foto: $error';
  }

  @override
  String get add_friend_failed_retry =>
      'Gagal menambahkan teman. Silakan coba lagi nanti.';

  @override
  String get remove_friend => 'Hapus Teman';

  @override
  String get report_character => 'Laporkan Karakter';

  @override
  String get block_character => 'Blokir Karakter';

  @override
  String get daily_encounter => 'Pertemuan Harian';

  @override
  String get discovery_hall => 'Aplikasi Jelajah';

  @override
  String get latest_recommendation => 'Rekomendasi Terbaru';

  @override
  String get popular_ranking => 'Peringkat Populer';

  @override
  String get character_features => 'Ciri Karakter';

  @override
  String get featured_new_star => 'Bintang Baru · Rekomendasi Utama';

  @override
  String get recently_added_characters => 'Karakter Baru Ditambahkan';

  @override
  String get no_tag_data => 'Belum ada data tag saat ini~';

  @override
  String get no_character_with_tag =>
      'Tidak ada karakter yang ditemukan dengan tag ini';

  @override
  String get voice_search_failed_retry =>
      'Pencarian suara gagal. Silakan coba lagi';

  @override
  String get voice_search_incomplete_retry =>
      'Pencarian tidak lengkap. Silakan coba lagi nanti';

  @override
  String get voice_data_incomplete => 'Data suara tidak lengkap';

  @override
  String get voice_generation_failed_retry =>
      'Gagal menghasilkan suara. Silakan coba lagi nanti';

  @override
  String get voice_playback_failed_retry =>
      'Gagal memutar suara. Silakan coba lagi';

  @override
  String get selected_voice_data_incomplete =>
      'Data suara yang dipilih tidak lengkap';

  @override
  String get private_voice_user_not_found =>
      'Pengguna tidak ditemukan. Tidak dapat memperbarui suara karakter pribadi';

  @override
  String get voice_selected_character_save_failed =>
      'Suara berhasil dipilih, tetapi gagal menyimpan data karakter';

  @override
  String get voice_binding_failed => 'Gagal mengikat suara';

  @override
  String get play_voice_tooltip => 'Putar Suara';

  @override
  String get avatar_label => 'Foto Profil';

  @override
  String get message_preview_image => '[Gambar]';

  @override
  String get message_preview_recording => '[Rekaman]';

  @override
  String get message_preview_voice => '[Pesan Suara]';

  @override
  String get send_failed_retry => 'Gagal mengirim. Silakan coba lagi nanti';

  @override
  String get media_upload_failed_retry =>
      'Pengunggahan media gagal. Silakan coba lagi';

  @override
  String get ai_thinking_too_long =>
      'Dia sepertinya sedang merenung. Silakan coba lagi nanti...';

  @override
  String get ai_reply_in_progress =>
      'Dia sedang membalas. Mohon tunggu sebentar dan jangan mengirim ulang';

  @override
  String get ai_response_blocked =>
      'Pikirannya terganggu, coba gunakan kalimat yang lebih lembut!';

  @override
  String get microphone_permission_required =>
      'Izin mikrofon diperlukan untuk merekam';

  @override
  String get no_recording_to_send => 'Tidak ada rekaman untuk dikirim';

  @override
  String get voice_uploading => 'Mengunggah pesan suara...';

  @override
  String get change_watermark_color => 'Ubah Warna Watermark';

  @override
  String get other_party_typing => 'Lawan bicara sedang mengetik...';

  @override
  String get chat_input_hint => 'Silakan ketik...';

  @override
  String get regenerate_sync_failed =>
      'Gagal sinkronisasi jumlah regenerasi. Silakan coba lagi';

  @override
  String get creator_public_works => 'Karya Publik';

  @override
  String get creator_received_likes => 'Suka Diterima';

  @override
  String get about_me => 'Tentang Saya';

  @override
  String get moment_input_hint => 'Bagikan perasaan Anda...';

  @override
  String character_play_count(int count) {
    return 'Dimainkan: $count kali';
  }

  @override
  String tag_page_title(String tag) {
    return 'Tag: #$tag';
  }

  @override
  String voice_preview_failed_detail(String code, String message) {
    return 'Pratinjau suara gagal: $code $message';
  }

  @override
  String messages_deleted_success(int count) {
    return 'Berhasil menghapus $count pesan';
  }

  @override
  String creator_work_load_failed(String error) {
    return 'Gagal memuat karya: $error';
  }

  @override
  String age_years_old(String age) {
    return '$age tahun';
  }

  @override
  String deleteFailedMessage(String error) {
    return 'Gagal menghapus: $error';
  }

  @override
  String loadCharacterDataFailed(String error) {
    return 'Gagal memuat data karakter: $error';
  }

  @override
  String get draftAvatarLoadFailed => 'Gagal memuat foto profil draf:';

  @override
  String get unnamedCreator => 'Kreator Tanpa Nama';

  @override
  String get profileNotYetFilled => 'Bio belum diisi';

  @override
  String get reportImageSizeLimit => 'Ukuran gambar tidak boleh melebihi 10 MB';

  @override
  String reportImageSelectFailed(String error) {
    return 'Gagal memilih gambar laporan: $error';
  }

  @override
  String get reportImageCannotSelect =>
      'Tidak dapat memilih gambar. Silakan coba lagi nanti';

  @override
  String get reportLoginRequired =>
      'Silakan login terlebih dahulu sebelum mengirim laporan';

  @override
  String get reportAnonymousPlayer => 'Pemain Anonim';

  @override
  String get reportSendSuccess =>
      'Laporan berhasil dikirim, terima kasih atas masukan Anda!';

  @override
  String reportSendFailed(String error) {
    return 'Gagal mengirim laporan pemain: $error';
  }

  @override
  String get reportNetworkFailed =>
      'Gagal mengirim. Silakan periksa jaringan Anda dan coba lagi';

  @override
  String get reportAttachImageLabel => 'Lampirkan Gambar (Opsional)';

  @override
  String get reportAttachImageHint =>
      'Saat melaporkan Bug atau mata uang tidak masuk, melampirkan tangkapan layar membantu tim kami memverifikasi lebih cepat.';

  @override
  String get reportOpeningAlbum => 'Membuka galeri...';

  @override
  String get reportSelectFromAlbum => 'Pilih dari Galeri Foto';

  @override
  String get reportSending => 'Mengirim...';

  @override
  String get reportSubmit => 'Kirim Laporan';

  @override
  String get reportRemoveImage => 'Hapus Gambar';

  @override
  String get reportImageSelected => 'Gambar Dipilih';

  @override
  String get reportChangeImage => 'Ubah';

  @override
  String get reloadTranslation => 'Muat Ulang Terjemahan';

  @override
  String get guideNotAvailableInLanguage =>
      'Panduan bermain saat ini belum tersedia dalam bahasa ini; menampilkan bahasa Mandarin Tradisional untuk sementara.';

  @override
  String get clearSearch => 'Hapus Pencarian';

  @override
  String get memoPermissionWarning =>
      'Izin notifikasi tidak aktif. Catatan akan tetap disimpan, tetapi pengingat sistem tidak akan muncul.';

  @override
  String memoSavedWithNotification(String name) {
    return 'Catatan disimpan! $name akan mengingatkan Anda!';
  }

  @override
  String get memoSavedNoPermission =>
      'Catatan disimpan, tetapi izin notifikasi belum diaktifkan.';

  @override
  String memoUpdatedWithNotification(String name) {
    return 'Catatan diperbarui! $name akan mengingatkan Anda!';
  }

  @override
  String get memoUpdatedNoPermission =>
      'Catatan diperbarui, tetapi saat ini tidak ada izin notifikasi.';

  @override
  String dataLoadError(String error) {
    return 'Terjadi kesalahan saat memuat data: $error';
  }

  @override
  String loadFailed(String error) {
    return 'Gagal memuat: $error';
  }

  @override
  String get dateFormatMonthDay => 'd MMM';

  @override
  String get timeFormatHourMinute => 'HH:mm';

  @override
  String get likeFeedPrompt =>
      'Menyukai momen ini? Kirimkan sedikit perhatian untuknya!';

  @override
  String get saveFeedPocket =>
      'Simpan momen spesial secara diam-diam ke dalam kantong Anda.';

  @override
  String get newComment => 'Komentar Baru';

  @override
  String get someFriend => 'Seorang teman';

  @override
  String get myBackpackAndPrivileges => 'Ransel & Hak Istimewa Saya';

  @override
  String get currentRomanticBond => 'Ikatan Romantis Terkumpul Saat Ini';

  @override
  String get physicalGiftBoxUnlockStatus =>
      'Status Pembukaan Kotak Hadiah Fisik:';

  @override
  String get topLovePhysicalVipBox =>
      'Kotak Hadiah Fisik VIP Eksklusif [Cinta Sejati]';

  @override
  String get physicalGiftBoxContents =>
      'Termasuk: Surat Tangan Eksklusif + Boneka Karakter + Surat Terima Kasih Resmi';

  @override
  String get modifyShippingAddress => 'Ubah Informasi Alamat Pengiriman';

  @override
  String get addressUnlockedFillNow =>
      'Terbuka! Ketuk di sini untuk mengisi info pengiriman';

  @override
  String get addressSuccessfullyRegistered =>
      'Anda telah berhasil mendaftarkan alamat pengiriman, kami akan menyiapkannya sesegera mungkin!';

  @override
  String amountNeededForPhysicalPrize(String amount) {
    return 'Kurang NT\$ $amount lagi untuk membuka hadiah fisik utama!';
  }

  @override
  String get avatarFrameHint =>
      'Petunjuk: Tampilan digital dan bingkai foto profil lainnya dapat dilihat dan dipasang di Toko atau Pengaturan.';

  @override
  String get closeButton => 'Tutup';

  @override
  String get physicalGiftBoxUnlockTitle =>
      'Pembukaan Kotak Hadiah Fisik [Cinta Sejati]';

  @override
  String get physicalGiftBoxUnlockThanks =>
      'Terima kasih atas dukungan terbaik Anda untuk Lian Lian Shi Guang!';

  @override
  String get physicalGiftBoxUnlockPrompt =>
      'Silakan isi informasi pengiriman di bawah ini, kami akan mengirimkan surat tangan dan boneka karakter untuk Anda:';

  @override
  String get recipientRealName => 'Nama Lengkap Penerima';

  @override
  String get contactPhone => 'Nomor Telepon';

  @override
  String get fullShippingAddress =>
      'Alamat Pengiriman Lengkap (termasuk Kode Pos)';

  @override
  String get desiredCharacterDollName => 'Nama Boneka Karakter yang Diinginkan';

  @override
  String get characterNameExample => 'Contoh: Nama karakter yang diinginkan';

  @override
  String get fillLater => 'Isi Nanti';

  @override
  String get fillCompleteAddressAndRoleHint =>
      'Harap isi informasi pengiriman dan nama karakter impian Anda secara lengkap!';

  @override
  String get shippingInfoSubmittedSuccess =>
      'Informasi pengiriman berhasil dikirim! Nantikan kejutan fisik dari kami!';

  @override
  String get confirmSubmit => 'Konfirmasi & Kirim';

  @override
  String get aboutMe => 'Tentang Saya';

  @override
  String get myBackpack => 'Ransel Saya';

  @override
  String get ownerExclusiveArea => 'Area Eksklusif Pemilik';

  @override
  String get enterShiguangAdminBackend => 'Masuk ke Konsol Admin Shiguang';

  @override
  String get errorOccurred => 'Terjadi kesalahan';

  @override
  String get creatorGuidelines => 'Panduan Kreator';

  @override
  String get playGuide => 'Panduan Bermain';

  @override
  String get lianlianShiguang => 'Lian Lian Shi Guang';

  @override
  String get copyrightNotice => '© 2026 Mo Yu Bai';

  @override
  String get cumulativeBenefits => 'Manfaat Akumulasi';

  @override
  String get perkFirstEncounter => 'Kesan Pertama';

  @override
  String get perkFirstEncounterReward => '20 Bunga + Gelar Pemula Eksklusif';

  @override
  String get perkGlimmerThrob => 'Debaran Samar';

  @override
  String get perkGlimmerThrobReward =>
      'Bingkai Foto Profil Eksklusif [Debaran Samar]';

  @override
  String get perkStarryWhisper => 'Bisikan Bintang';

  @override
  String get perkStarryWhisperReward => 'Gelembung Chat Eksklusif + 50 Bunga';

  @override
  String get perkRomanticSunset => 'Senja Romantis';

  @override
  String get perkRomanticSunsetReward => 'Ikon Aplikasi Eksklusif';

  @override
  String get perkHeartbeat => 'Detak Jantung';

  @override
  String get perkHeartbeatReward => 'Efek Ketukan Layar + 100 Bunga';

  @override
  String get perkEternalVow => 'Janji Abadi';

  @override
  String get perkEternalVowReward =>
      'Bingkai Profil Animasi Tingkat Lanjut + 200 Bunga';

  @override
  String get perkSoulIntersection => 'Pertemuan Jiwa';

  @override
  String get perkSoulIntersectionReward =>
      'Efek Gelembung Chat Animasi + Gelar Tingkat Lanjut Eksklusif';

  @override
  String get perkExclusiveWait => 'Kesetiaan Eksklusif';

  @override
  String get perkExclusiveWaitReward => 'Plat Nama Animasi Mewah + 500 Bunga';

  @override
  String get perkBrilliantGalaxy => 'Galaksi Megah';

  @override
  String get perkBrilliantGalaxyReward =>
      'Efek Masuk Eksklusif + Layanan Pelanggan Khusus';

  @override
  String get perkTopBeloved => 'Cinta Sejati';

  @override
  String get perkTopBelovedReward => 'Kotak Hadiah Fisik VIP Eksklusif';

  @override
  String get cumulativeRomanticBond => 'Ikatan Romantis Akumulasi';

  @override
  String get allTopPrivilegesUnlocked =>
      'Anda telah membuka semua hak istimewa tertinggi!';

  @override
  String rechargeAmountForNextTier(String amount) {
    return 'Top up NT\$ $amount lagi untuk membuka tingkat berikutnya';
  }

  @override
  String get storyContentCannotBeEmpty => 'Konten cerita tidak boleh kosong';

  @override
  String get writeYourStoryHint => 'Tuliskan kisah kalian...';

  @override
  String get characterBannerTitle => 'Banner Halaman Utama Karakter';

  @override
  String get mailDeleteTitle => 'Hapus Pesan';

  @override
  String mailDeleteConfirm(int count) {
    return 'Yakin ingin menghapus $count pesan?\nPesan yang dihapus tidak dapat dipulihkan.';
  }

  @override
  String mailDeleteSuccess(int count) {
    return '$count pesan telah dihapus';
  }

  @override
  String get mailDeleteFailed => 'Gagal menghapus. Silakan coba lagi nanti.';

  @override
  String get mailCancelSelection => 'Batalkan Pilihan';

  @override
  String mailSelectedCount(int count) {
    return '$count dipilih';
  }

  @override
  String get moreOptions => 'Lainnya';

  @override
  String mailDeleteSelected(int count) {
    return 'Hapus $count pesan';
  }

  @override
  String get officialManagementTeam => 'Tim Manajemen LoveyDovey';

  @override
  String get rewardCampaignTitle => 'Hadiah Acara';

  @override
  String get rewardCampaignMissingData =>
      'Pesan hadiah ini tidak memiliki data acara. Silakan coba lagi nanti.';

  @override
  String rewardCampaignClaimSuccess(int amount) {
    return 'Berhasil menerima $amount Bunga';
  }

  @override
  String get rewardCampaignAlreadyClaimed => 'Hadiah ini sudah diterima';

  @override
  String get rewardCampaignClaimFailed =>
      'Gagal menerima. Silakan coba lagi nanti.';

  @override
  String get rewardCampaignContains => 'Pesan ini berisi';

  @override
  String rewardCampaignFlowerAmount(int amount) {
    return '$amount Bunga';
  }

  @override
  String rewardCampaignDeadline(String date) {
    return 'Batas waktu penerimaan: $date';
  }

  @override
  String get rewardCampaignClaiming => 'Sedang menerima…';

  @override
  String get rewardCampaignClaimed => 'Sudah diterima';

  @override
  String get rewardCampaignEnded => 'Acara telah berakhir';

  @override
  String get rewardCampaignClaimButton => 'Terima Hadiah';

  @override
  String get mailDetailTitle => 'Pesan';

  @override
  String mailSender(String name) {
    return 'Pengirim: $name';
  }

  @override
  String get mailCaseNumber => 'Nomor Kasus';

  @override
  String get mailCopyCaseNumber => 'Salin Nomor Kasus';

  @override
  String get mailCaseNumberCopied => 'Nomor kasus disalin';

  @override
  String get profilePageAboutMe => 'Tentang Saya';

  @override
  String get profilePageTabBio => 'Bio';

  @override
  String get profilePageTabCharacters => 'Karakter';

  @override
  String get profilePageTabMoments => 'Momen';

  @override
  String get profilePageEditProfile => 'Edit Profil';

  @override
  String get profilePageFriends => 'Teman';

  @override
  String get profilePageWorks => 'Karya';

  @override
  String get profilePageFollowing => 'Mengikuti';

  @override
  String get profilePageFollowers => 'Pengikut';

  @override
  String get profilePageHeartbeatDiary => 'Catatan Detak Hati';

  @override
  String get profilePageEditCharacter => 'Edit Karakter';

  @override
  String get profilePagePreviewCharacter => 'Pratinjau Profil Karakter';

  @override
  String get profilePageNoBio => 'Belum ada bio';

  @override
  String get profilePageNoBioHint =>
      'Ketuk untuk menulis sesuatu tentang dirimu.';

  @override
  String get profilePageCreateCharacter => 'Buat Karakter Baru';

  @override
  String get profilePageNoCharacters => 'Belum ada karakter yang dibuat';

  @override
  String get profilePageNoCharactersHint =>
      'Mulailah membuat karakter pertamamu.';

  @override
  String get profilePageCharacterActions => 'Tindakan Karakter';

  @override
  String get profilePagePublic => 'Publik';

  @override
  String get profilePagePrivate => 'Pribadi';

  @override
  String get profilePageCreator => 'Kreator';

  @override
  String get profilePageSelectPostingIdentity =>
      'Pilih Identitas untuk Memposting';

  @override
  String get profilePagePostAsCreator => 'Posting sebagai Kreator';

  @override
  String get profilePagePublicCharacter => 'Karakter Publik';

  @override
  String get profilePagePrivateCharacter => 'Karakter Pribadi';

  @override
  String get profilePagePleaseSignIn => 'Silakan masuk terlebih dahulu';

  @override
  String get profilePagePublishMoment => 'Publikasikan Momen';

  @override
  String get profilePageFilterAll => 'Semua';

  @override
  String get profilePageFilterCreator => 'Saya';

  @override
  String get profilePageFilterCharacter => 'Karakter';

  @override
  String get profilePageMomentsLoadFailed => 'Gagal memuat momen';

  @override
  String get profilePageTryAgainLater => 'Silakan coba lagi nanti.';

  @override
  String get profilePageNoCreatorMoments => 'Kamu belum memublikasikan momen';

  @override
  String get profilePageNoCreatorMomentsHint =>
      'Konten yang dipublikasikan sebagai kreator akan muncul di sini.';

  @override
  String get profilePageNoCharacterMoments =>
      'Karaktermu belum memublikasikan momen';

  @override
  String get profilePageNoCharacterMomentsHint =>
      'Konten yang dipublikasikan sebagai karakter akan muncul di sini.';

  @override
  String get profilePageNoMoments => 'Belum ada momen';

  @override
  String get profilePageNoMomentsHint =>
      'Momen yang dipublikasikan olehmu dan karaktermu akan muncul di sini.';

  @override
  String get profilePageDeleteMomentTitle => 'Hapus Momen';

  @override
  String get profilePageDeleteMomentConfirm =>
      'Yakin ingin menghapus momen ini secara permanen?';

  @override
  String get profilePageCancel => 'Batal';

  @override
  String get profilePageDelete => 'Hapus';

  @override
  String get profilePageMomentDeleted => 'Momen telah dihapus';

  @override
  String get profilePageDeleteFailed =>
      'Gagal menghapus. Silakan coba lagi nanti.';

  @override
  String get profilePageReferralCompleted => 'Undangan Bintang Selesai';

  @override
  String profilePageInviter(String inviterId) {
    return 'Pengundang: $inviterId';
  }

  @override
  String get profilePageReferralRewardReceived =>
      'Kedua pihak telah menerima 50 Bunga';

  @override
  String get profilePageClaimed => 'Sudah diterima';

  @override
  String profilePageInviterBound(String inviterId) {
    return 'Pengundang berhasil ditautkan: $inviterId';
  }

  @override
  String get profilePageReferralProgressHint =>
      'Setelah menyelesaikan 15 pesan obrolan, kedua pihak masing-masing akan menerima 50 Bunga';

  @override
  String get profilePageAlreadyCheckedIn =>
      'Kamu sudah melakukan check-in hari ini';

  @override
  String get profilePageReferralBindFailed =>
      'Gagal menautkan. Silakan coba lagi nanti.';

  @override
  String get profilePageCharacterNotFound =>
      'Data karakter ini tidak ditemukan';

  @override
  String get periodGuideTitle =>
      'Bagaimana cara menggunakan Catatan Menstruasi?';

  @override
  String get periodGuideContent =>
      '① Pilih tanggal pada kalender terlebih dahulu.\n② Pilih “Mulai Hari Ini”, “Masih Menstruasi”, atau “Berakhir Hari Ini”.\n③ Pilih suasana hati dan kondisi fisikmu hari ini. Kamu juga dapat menambahkan catatan sendiri.\n④ Tekan Simpan agar karakter dapat memahami kondisimu hari ini saat mengobrol.\n\nTanggal prediksi akan disesuaikan berdasarkan riwayat catatanmu dan hanya digunakan sebagai referensi untuk pencatatan pribadi.';

  @override
  String get periodGotIt => 'Saya Mengerti';

  @override
  String get periodSelectAtLeastOne =>
      'Pilih setidaknya satu item untuk dicatat';

  @override
  String get periodFutureDateError =>
      'Status menstruasi tidak dapat ditandai pada tanggal mendatang.';

  @override
  String get periodAlreadyOngoingError =>
      'Sudah ada periode menstruasi yang berlangsung. Selesaikan periode tersebut terlebih dahulu.';

  @override
  String get periodNoOngoingError =>
      'Saat ini tidak ada periode menstruasi yang berlangsung. Pilih “Mulai Hari Ini” terlebih dahulu.';

  @override
  String get periodBeforeStartError =>
      'Tanggal tidak boleh lebih awal dari tanggal dimulainya periode menstruasi saat ini.';

  @override
  String get periodEndBeforeStartError =>
      'Tanggal berakhir tidak boleh lebih awal dari tanggal mulai.';

  @override
  String periodRecordSaved(String date) {
    return 'Catatan untuk $date telah disimpan';
  }

  @override
  String get periodSaveFailed => 'Gagal menyimpan. Silakan coba lagi nanti';

  @override
  String get periodDeleteTitle => 'Hapus catatan menstruasi ini?';

  @override
  String get periodDeleteContent =>
      'Setelah dihapus, rata-rata siklus dan prediksi berikutnya akan dihitung ulang.';

  @override
  String get periodCancel => 'Batal';

  @override
  String get periodDelete => 'Hapus';

  @override
  String get periodNoOngoing =>
      'Saat ini tidak ada periode menstruasi yang berlangsung';

  @override
  String periodDayCount(int count) {
    return 'Hari ke-$count menstruasi';
  }

  @override
  String get periodHelp => 'Petunjuk Penggunaan';

  @override
  String get periodAverageCycle => 'Rata-rata Siklus';

  @override
  String get periodAverageDuration => 'Rata-rata Durasi Menstruasi';

  @override
  String periodDays(int count) {
    return '$count hari';
  }

  @override
  String get periodNextPrediction => 'Prediksi Berikutnya';

  @override
  String get periodCalculatedAfterRecording => 'Dihitung setelah pencatatan';

  @override
  String get periodInsufficientData =>
      'Data saat ini belum mencukupi. Untuk sementara, prediksi akan menggunakan siklus 28 hari dan durasi menstruasi 5 hari.';

  @override
  String get periodPredictionDisclaimer =>
      'Prediksi dibuat berdasarkan catatan yang tersedia. Tanggal hanya digunakan sebagai referensi untuk pencatatan pribadi.';

  @override
  String get periodStartedToday => 'Mulai Hari Ini';

  @override
  String get periodStillOngoing => 'Masih Menstruasi';

  @override
  String get periodEndedToday => 'Berakhir Hari Ini';

  @override
  String get periodDateNotReached => 'Hari ini belum tiba～';

  @override
  String get periodDateBeforeStart =>
      'Tanggal ini lebih awal dari tanggal dimulainya periode menstruasi saat ini.';

  @override
  String get periodMoodOkay => 'Cukup Baik';

  @override
  String get periodMoodHappy => 'Senang';

  @override
  String get periodMoodLow => 'Sedih';

  @override
  String get periodMoodUnwell => 'Tidak Enak Badan';

  @override
  String get periodMoodIrritable => 'Mudah Kesal';

  @override
  String get periodMoodTired => 'Lelah';

  @override
  String get periodMoodAnxious => 'Cemas';

  @override
  String get periodSymptomAbdominalPain => 'Sakit Perut';

  @override
  String get periodSymptomLowerBackPain => 'Nyeri Pinggang';

  @override
  String get periodSymptomHeadache => 'Sakit Kepala';

  @override
  String get periodSymptomBreastTenderness => 'Nyeri Payudara';

  @override
  String get periodSymptomSwelling => 'Bengkak';

  @override
  String get periodSymptomSleepy => 'Mengantuk';

  @override
  String get periodSymptomIncreasedAppetite => 'Nafsu Makan Meningkat';

  @override
  String get periodSymptomDigestiveDiscomfort => 'Gangguan Pencernaan';

  @override
  String periodDiaryTitle(String characterName) {
    return 'Catatan Perhatian dari $characterName';
  }

  @override
  String get periodLoadFailed =>
      'Gagal memuat catatan. Silakan coba lagi nanti';

  @override
  String get periodWeekdaySun => 'Min';

  @override
  String get periodWeekdayMon => 'Sen';

  @override
  String get periodWeekdayTue => 'Sel';

  @override
  String get periodWeekdayWed => 'Rab';

  @override
  String get periodWeekdayThu => 'Kam';

  @override
  String get periodWeekdayFri => 'Jum';

  @override
  String get periodWeekdaySat => 'Sab';

  @override
  String get periodSaveInstruction =>
      'Setelah memilih status, tekan “Simpan Catatan Hari Ini” di bagian bawah untuk menyimpannya.';

  @override
  String get periodTodayMood =>
      'Suasana Hati Hari Ini (Boleh pilih lebih dari satu)';

  @override
  String get periodMoodDescription =>
      'Ini adalah catatan harian untuk hari tersebut, bukan ikon yang ditampilkan pada kalender.';

  @override
  String get periodOtherMood => 'Suasana Hati Lainnya';

  @override
  String get periodOtherMoodHint => 'Contoh: merasa tersakiti, tidak aman……';

  @override
  String get periodTodaySymptoms =>
      'Kondisi Fisik Hari Ini (Boleh pilih lebih dari satu)';

  @override
  String get periodOtherSymptom => 'Kondisi Fisik Lainnya';

  @override
  String get periodOtherSymptomHint =>
      'Contoh: merasa kedinginan, tidak nafsu makan……';

  @override
  String periodNoteForCharacter(String characterName) {
    return 'Hal yang ingin kamu sampaikan kepada $characterName (Opsional)';
  }

  @override
  String get periodNoteHint =>
      'Contoh: hari ini aku ingin beristirahat dengan tenang dan tidak ingin didesak……';

  @override
  String get periodSaving => 'Menyimpan…';

  @override
  String get periodSaveToday => 'Simpan Catatan Hari Ini';

  @override
  String get periodHistory => 'Riwayat Menstruasi';

  @override
  String get periodOngoing => 'Sedang Berlangsung';

  @override
  String periodTotalDays(int count) {
    return 'Total $count hari';
  }

  @override
  String get periodDeleteRecord => 'Hapus Catatan';

  @override
  String get privateProfilePleaseSignIn => 'Silakan masuk terlebih dahulu';

  @override
  String privateProfileLoreLoadFailed(String error) {
    return 'Gagal memuat Fragmen Memori: $error';
  }

  @override
  String privateProfileWriteNewLore(int count, int limit) {
    return 'Tulis Fragmen Memori Baru ($count / $limit)';
  }

  @override
  String get privateProfileNoLore => 'Belum ada Fragmen Memori';

  @override
  String get privateProfileNoLoreHint =>
      'Kamu dapat mengatur pengaturan uji coba, petunjuk cerita, dan kenangan penting karakter di sini.';

  @override
  String get privateProfileUntitledLore => 'Fragmen Tanpa Judul';

  @override
  String get privateProfileEdit => 'Edit';

  @override
  String get privateProfileDelete => 'Hapus';

  @override
  String get privateProfileAddLore => 'Tambahkan Fragmen Memori';

  @override
  String get privateProfileLoreTitle => 'Judul';

  @override
  String get privateProfileLoreTeaser => 'Petunjuk Singkat';

  @override
  String get privateProfileLoreContent => 'Isi Lengkap';

  @override
  String get privateProfileLockLore => 'Kunci Fragmen';

  @override
  String get privateProfileLockLoreHint =>
      'Karakter pribadi saat ini hanya dapat dilihat oleh kreator. Kolom ini akan tetap disimpan agar dapat digunakan saat karakter dijadikan publik.';

  @override
  String get privateProfileCancel => 'Batal';

  @override
  String get privateProfileTitleContentRequired =>
      'Silakan masukkan judul dan isi';

  @override
  String get privateProfileLoreAdded => 'Fragmen Memori telah ditambahkan';

  @override
  String get privateProfileAddFailed =>
      'Gagal menambahkan. Silakan coba lagi nanti';

  @override
  String get privateProfilePublish => 'Publikasikan';

  @override
  String get privateProfileDeleteLoreTitle => 'Hapus Fragmen Memori';

  @override
  String get privateProfileDeleteLoreConfirm =>
      'Yakin ingin menghapus Fragmen Memori ini secara permanen?';

  @override
  String get privateProfileLoreDeleted => 'Fragmen Memori telah dihapus';

  @override
  String get privateProfileDeleteFailed =>
      'Gagal menghapus. Silakan coba lagi nanti';

  @override
  String get privateProfileEditLore => 'Edit Fragmen Memori';

  @override
  String get privateProfileSave => 'Simpan';

  @override
  String get editProfileBirthdayReminderTitle => 'Pengingat Kecil';

  @override
  String get editProfileBirthdayReminderContent =>
      'Tanggal lahirmu akan memengaruhi ucapan ulang tahun dari karakter, hadiah ulang tahun, dan acara terkait.\n\nSebaiknya pastikan tanggal lahirmu sudah benar sebelum menyelesaikan pengaturan\nagar hadiah ulang tahun berikutnya tidak terpengaruh.';

  @override
  String get editProfileGotIt => 'Saya Mengerti';

  @override
  String get editProfileBirthdayConfirmTitle => 'Konfirmasi Tanggal Lahir';

  @override
  String get editProfileBirthdayConfirmContent =>
      'Pastikan tanggal lahirmu sudah benar.\n\nTanggal lahir akan digunakan untuk ucapan ulang tahun, hadiah ulang tahun, dan acara terkait.\n\nUntuk mencegah hadiah ulang tahun diterima lebih dari satu kali, tanggal lahir tidak dapat diubah lagi setelah pengaturan selesai.\n\nYakin ingin menggunakan tanggal lahir ini?';

  @override
  String get editProfileReturnToEdit => 'Kembali untuk Mengedit';

  @override
  String get editProfileConfirmSetting => 'Konfirmasi Pengaturan';

  @override
  String get editProfileDefaultNickname => 'Pengembara yang Baru Dikenal';

  @override
  String get editProfileNoChanges => 'Tidak ada perubahan yang perlu disimpan';

  @override
  String editProfileCreateFailed(String error) {
    return 'Gagal membuat data: $error';
  }

  @override
  String editProfileAvatarNumber(int number) {
    return 'Avatar $number';
  }

  @override
  String get editProfileImageSelectionFailed =>
      'Gagal memilih gambar. Silakan pilih gambar lain';

  @override
  String get editProfileCancel => 'Batal';

  @override
  String get editProfileConfirm => 'Konfirmasi';

  @override
  String get editProfileImageProcessingFailed =>
      'Gagal memproses gambar. Silakan pilih gambar lain';

  @override
  String editProfileLoadFailed(String error) {
    return 'Gagal memuat data: $error';
  }

  @override
  String get editProfileBioLabel => 'Bio';

  @override
  String get editProfileBioHelper =>
      'Perkenalkan dirimu atau gaya kreatifmu secara singkat';

  @override
  String get editProfileBioHint =>
      'Contoh: Saya suka menciptakan karakter romansa fantasi, obsesif, dan imersif.';

  @override
  String get editProfileUserNotFound => 'Pengguna tidak ditemukan';

  @override
  String get editProfileGenerateIdFailed =>
      'Gagal membuat ID Pemain. Silakan coba lagi';

  @override
  String get editProfileSignedInUserNotFound =>
      'Pengguna yang sedang masuk tidak ditemukan';

  @override
  String editProfileAvatarReadFailed(int statusCode) {
    return 'Gagal memuat avatar. Kode status: $statusCode';
  }

  @override
  String editProfileAvatarFileNotFound(String path) {
    return 'File avatar yang dipilih tidak ditemukan: $path';
  }

  @override
  String get editProfileAvatarEmpty => 'Data gambar avatar kosong';

  @override
  String get chatPageSendFailed => 'Gagal mengirim. Silakan coba lagi nanti';

  @override
  String get chatPageRegenerateFailed =>
      'Gagal membuat ulang. Pesan asli tetap disimpan. Silakan coba lagi.';

  @override
  String get chatPageRegenerating => 'Sedang berpikir ulang...';

  @override
  String get chatPageThinkingTooLong =>
      'Sepertinya dia sedang berpikir keras. Silakan coba lagi nanti……';

  @override
  String get chatPageAlreadyReplying =>
      'Dia sedang membalas. Tunggu sebentar dan jangan mengirim ulang.';

  @override
  String get chatPageMediaUploadFailed =>
      'Gagal mengunggah media. Silakan coba lagi.';

  @override
  String get chatPageReportReceived =>
      'Terima kasih atas laporanmu. Kami akan memeriksanya sesegera mungkin.';

  @override
  String chatPageMessagesDeleted(int count) {
    return 'Berhasil menghapus $count pesan';
  }

  @override
  String chatPageSelectPhotoFailed(String error) {
    return 'Tidak dapat memilih foto: $error';
  }

  @override
  String get chatPageRecordingNotFound => 'File rekaman tidak ditemukan';

  @override
  String get chatPageRecordingEmpty => 'File rekaman kosong';

  @override
  String chatPageAudioPlaybackFailed(String error) {
    return 'Gagal memutar audio: $error';
  }

  @override
  String get chatPageMicrophonePermissionRequired =>
      'Izin mikrofon diperlukan untuk merekam audio';

  @override
  String chatPageStartRecordingFailed(String error) {
    return 'Tidak dapat memulai perekaman: $error';
  }

  @override
  String get chatPageRecordingCreationFailed =>
      'Gagal membuat file rekaman. Silakan rekam ulang.';

  @override
  String chatPageRecordingFailed(String error) {
    return 'Perekaman gagal: $error';
  }

  @override
  String get chatPageRecordingNotFoundRetry =>
      'File rekaman tidak ditemukan. Silakan rekam ulang.';

  @override
  String get chatPageRecordingEmptyRetry =>
      'File rekaman kosong. Silakan rekam ulang.';

  @override
  String get chatPageNoRecordingToSend =>
      'Tidak ada rekaman yang dapat dikirim';

  @override
  String chatPagePointCost(int count) {
    return '$count poin';
  }

  @override
  String get chatPageVoiceUploading => 'Mengunggah rekaman suara……';

  @override
  String get chatPageChangeWatermarkColor => 'Ubah Warna Tanda Air';

  @override
  String chatPageMinutesSeconds(int minutes, int seconds) {
    return '$minutes menit $seconds detik';
  }

  @override
  String chatPageSeconds(int seconds) {
    return '$seconds detik';
  }

  @override
  String get characterEditSelectSupportingCharacter =>
      'Silakan pilih karakter pendukung.';

  @override
  String get characterEditSelectGender => 'Silakan pilih gender karakter.';

  @override
  String get characterEditCharacterSettings => 'Pengaturan Karakter';

  @override
  String get characterEditWorldview => 'Latar Dunia';

  @override
  String get characterEditSettingsMinLength =>
      'Pengaturan karakter harus berisi setidaknya 10 karakter.';

  @override
  String get characterEditWorldviewMinLength =>
      'Latar dunia harus berisi setidaknya 20 karakter.';

  @override
  String get characterEditSupportingCharacters => 'Karakter Pendukung';

  @override
  String get characterEditCharacterImage => 'Gambar Karakter';

  @override
  String get characterEditWorldviewHint =>
      'Jelaskan latar belakang, sejarah, zaman, wilayah, faksi, sistem, teknologi, sihir, dan aturan dunia.';

  @override
  String get characterEditSettingsHint =>
      'Jelaskan kepribadian, nilai-nilai, cara berpikir, reaksi emosional, kebiasaan perilaku, cara berbicara, dan keyakinan utama karakter.';

  @override
  String get characterEditUnknownCharacter => 'Karakter Tidak Dikenal';

  @override
  String get characterEditEditSupportingCharacter => 'Edit Karakter Pendukung';

  @override
  String get characterEditAddSupportingCharacter =>
      'Tambahkan Karakter Pendukung';

  @override
  String get characterEditSupportingCharacterName => 'Nama Karakter Pendukung';

  @override
  String get characterEditGender => 'Gender';

  @override
  String get characterEditMale => 'Laki-laki';

  @override
  String get characterEditFemale => 'Perempuan';

  @override
  String get characterEditOther => 'Lainnya';

  @override
  String get characterEditAge => 'Usia';

  @override
  String get characterEditIdentityOccupation => 'Identitas／Pekerjaan';

  @override
  String get characterEditRelationshipWithMain =>
      'Hubungan dengan Karakter Utama';

  @override
  String get characterEditRelationshipHint =>
      'Jelaskan masa lalu, posisi, perasaan, rahasia, dan hubungan saat ini dengan karakter utama.';

  @override
  String get characterEditCharacterProfile => 'Profil Karakter';

  @override
  String get characterEditCharacterProfileHint =>
      'Jelaskan kepribadian, penampilan, kebiasaan, nilai-nilai, kemampuan, kesukaan, hal yang tidak disukai, dan pengalaman penting karakter.';

  @override
  String get characterEditSpeakingStyle => 'Gaya Bicara';

  @override
  String get characterEditSpeakingStyleHint =>
      'Contoh: berbicara cepat, suka melontarkan komentar sarkastis, dan berbicara terus terang.';

  @override
  String get characterEditSupportingNameRequired =>
      'Silakan masukkan nama karakter pendukung.';

  @override
  String get characterEditSupportingGenderRequired =>
      'Silakan pilih gender karakter pendukung.';

  @override
  String get characterEditProfileRequired => 'Silakan isi profil karakter.';

  @override
  String get characterEditRelationshipTooLong =>
      'Deskripsi hubungan dengan karakter utama telah melebihi 1.500 karakter.';

  @override
  String get characterEditProfileTooLong =>
      'Profil karakter telah melebihi 1.500 karakter.';

  @override
  String get characterEditSave => 'Simpan';

  @override
  String get characterEditAdd => 'Tambahkan';

  @override
  String get creatorProfileNoBio => 'Belum ada bio';

  @override
  String get creatorProfileNoBioHint => 'Kreator ini belum menambahkan bio.';

  @override
  String get creatorProfileNoCreatorMoments =>
      'Kreator belum memublikasikan momen';

  @override
  String get creatorProfileNoCreatorMomentsHint =>
      'Konten publik yang dipublikasikan sebagai kreator akan muncul di sini.';

  @override
  String get creatorProfileNoCharacterMoments =>
      'Karakter milik kreator belum memublikasikan momen';

  @override
  String get creatorProfileNoCharacterMomentsHint =>
      'Konten yang dipublikasikan oleh karakter publik milik kreator akan muncul di sini.';

  @override
  String get creatorProfileNoPublicMoments => 'Belum ada momen publik';

  @override
  String get creatorProfileNoPublicMomentsHint =>
      'Momen publik yang dipublikasikan oleh kreator dan karakternya akan muncul di sini.';

  @override
  String get creatorProfilePublicWorks => 'Karya Publik';

  @override
  String get creatorProfileLikesReceived => 'Suka yang Diterima';

  @override
  String get creatorProfileFollow => 'Ikuti';

  @override
  String get creatorProfileFollowing => 'Mengikuti';

  @override
  String get creatorProfileUnfollowed => 'Berhenti mengikuti';

  @override
  String creatorProfileFollowedCreator(String creatorName) {
    return 'Mengikuti $creatorName';
  }

  @override
  String get creatorProfileOperationFailed =>
      'Operasi gagal. Silakan coba lagi nanti';

  @override
  String creatorProfileWorksLoadFailed(String error) {
    return 'Gagal memuat karya: $error';
  }

  @override
  String get characterProfileShareInvitation =>
      'Undangan pertemuan dari LoveyDovey';

  @override
  String characterProfileShareCreator(String creatorName) {
    return 'Kreator: $creatorName';
  }

  @override
  String characterProfileShareMessage(String characterName) {
    return 'Cari “$characterName” di LoveyDovey dan mulailah kisah yang hanya menjadi milik kalian berdua.';
  }

  @override
  String get characterProfileInvitationLabel => 'Kartu Undangan Karakter';

  @override
  String characterProfileCardCreator(String creatorName) {
    return 'Kreator  $creatorName';
  }

  @override
  String get characterProfileCardSearchHint =>
      'Cari karakter dan mulailah pertemuan';

  @override
  String get characterProfileScanToDownload => 'Pindai untuk Mengunduh';

  @override
  String characterProfileShareTitle(String characterName) {
    return 'Bagikan karakter “$characterName”';
  }

  @override
  String characterProfileShareSubject(String characterName) {
    return 'Temui $characterName di LoveyDovey';
  }

  @override
  String get characterProfileShareFailed =>
      'Gagal membuat kartu undangan. Silakan coba lagi nanti';

  @override
  String get characterProfilePrivateShareUnavailable =>
      'Karakter pribadi saat ini tidak dapat dibagikan';

  @override
  String get characterProfileShareCard => 'Bagikan Kartu Undangan';

  @override
  String get characterProfileShareCharacter => 'Bagikan Karakter';

  @override
  String get characterProfileReportCharacter => 'Laporkan Karakter';

  @override
  String get characterProfileTranslate => 'Terjemahkan';

  @override
  String get loginMethodInfoTooltip => 'Informasi Metode Login';

  @override
  String get characterEditCoreSetting => 'Pengaturan Inti Karakter';

  @override
  String get characterEditCoreSettingHint =>
      'Jelaskan kepribadian karakter, pola perilaku, cara berinteraksi dengan orang lain, dan gaya bicaranya.\n\nContoh: Dia terlihat dingin dan pendiam, tetapi sebenarnya sangat perhatian. Dia menjaga jarak dengan orang asing, merawat orang yang disukainya melalui tindakan, berbicara dengan singkat dan terus terang, serta tidak menggunakan panggilan yang terlalu manis atau genit.';

  @override
  String get characterEditNameDescription =>
      'Ini adalah nama karakter yang ditampilkan kepada publik. Sistem akan membuat nama pengguna karakter secara otomatis setelah karakter selesai dibuat.';

  @override
  String get characterEditNameHint => 'Masukkan nama karakter';

  @override
  String get characterEditAgeDescription =>
      'Tentukan usia karakter. Anda juga dapat mengisi usia yang terlihat sesuai dengan latar dunianya.';

  @override
  String get characterEditAgeHint => 'Contoh: 25';

  @override
  String get characterEditOccupationDescription =>
      'Identitas atau pekerjaan karakter saat ini, seperti pelajar, dokter, kesatria, atau pengusaha.';

  @override
  String get characterEditBirthdayDescription =>
      'Tentukan tanggal lahir karakter menggunakan empat digit atau pisahkan bulan dan tanggal dengan garis miring.';

  @override
  String get characterEditBirthdayHint => 'Contoh: 0825 atau 08/25';

  @override
  String get characterEditHeightDescription =>
      'Tentukan tinggi karakter dalam sentimeter.';

  @override
  String get characterEditHeightHint => 'Contoh: 182';

  @override
  String get characterEditGenderDescription =>
      'Sistem akan menggunakan kata ganti yang sesuai berdasarkan gender karakter.';

  @override
  String get characterEditAppearanceDescription =>
      'Jelaskan fitur wajah, gaya rambut, pakaian, dan ciri fisik karakter lainnya.';

  @override
  String get characterEditPlayerIdentityDescription =>
      'Tentukan identitas pemain dalam cerita, seperti asisten, teman sekelas, atau teman masa kecil.';

  @override
  String get characterEditWorldviewDescription =>
      'Jelaskan era, lokasi, latar sosial, dan aturan khusus dalam cerita. Konten ini akan ditampilkan secara publik pada bagian “Pengenalan Karakter” di halaman karakter, jadi hindari mencantumkan rahasia atau detail alur yang tidak ingin diketahui pemain sebelumnya.';

  @override
  String get characterEditStorySummaryDescription =>
      'Perkenalkan cerita secara singkat dalam satu kalimat agar situasi karakter dapat dipahami dengan cepat.';

  @override
  String get characterEditStorySummaryHint =>
      'Contoh: Kisah cinta yang dimulai dari hubungan kontrak dengan seorang dokter yang dingin';

  @override
  String get characterEditInitialStoryDescription =>
      'Situasi cerita yang akan dilihat pemain saat pertama kali memasuki ruang obrolan.';

  @override
  String get characterEditFirstLineDescription =>
      'Kalimat pertama yang diucapkan karakter saat pertama kali bertemu dengan pemain.';

  @override
  String get characterEditCustomStatusBar => 'Bilah Status Cerita (Opsional)';

  @override
  String get characterEditCustomStatusBarDescription =>
      'Hanya berlaku untuk Mode Cerita dan Mode Imersif. Anda dapat mengatur status, lokasi, pakaian, atau informasi hubungan karakter agar selalu ditampilkan di akhir balasan. Jika dibiarkan kosong, bilah status tidak akan dibuat.';

  @override
  String get characterProfileCharacterIntro => 'Pengenalan Karakter';

  @override
  String get characterProfileNoIntroduction =>
      'Kreator belum menambahkan pengenalan karakter';

  @override
  String get characterProfileViewMore => 'Lihat Selengkapnya';

  @override
  String get characterProfileCollapse => 'Tampilkan Lebih Sedikit';

  @override
  String get characterEditSelectedTagOrder =>
      'Seret tag yang dipilih untuk menyesuaikan urutan tampilannya';

  @override
  String get mailActivityGiftFallback => 'Hadiah Acara';

  @override
  String get mailFilterAll => 'Semua';

  @override
  String get mailFilterCollected => 'Tersimpan';

  @override
  String get mailCollectedEmptyTitle => 'Belum ada surat yang disimpan';

  @override
  String get mailCollectedEmptyHint =>
      'Buka surat yang ingin disimpan, lalu ketuk tombol simpan di sudut kanan atas.';

  @override
  String get mailQixiLimitedBadge => 'Edisi Terbatas Qixi';

  @override
  String get mailQixiThreeDayPromise => 'Qixi LoveyDovey・Janji Tiga Hari';

  @override
  String mailQixiFromCharacter(String characterName) {
    return 'Surat Qixi dari $characterName';
  }

  @override
  String mailFromCharacter(String characterName) {
    return 'Dari $characterName';
  }

  @override
  String get mailQixiCollectionLabel => 'Koleksi Terbatas Qixi 2026';

  @override
  String get mailShareGenerating => 'Membuat gambar untuk dibagikan……';

  @override
  String mailShareQixiMessage(String characterName) {
    return 'Aku menerima surat edisi terbatas Qixi dari $characterName';
  }

  @override
  String get mailShareDefaultMessage => 'Surat dari 「LoveyDovey」';

  @override
  String get mailShareImageFailed =>
      'Gagal membuat gambar untuk dibagikan. Silakan coba lagi nanti';

  @override
  String get mailCollectedSuccess => 'Surat ini telah disimpan';

  @override
  String get mailCollectedCancelled => 'Surat dihapus dari daftar tersimpan';

  @override
  String get mailCollectedUpdateFailed =>
      'Gagal memperbarui status penyimpanan. Silakan coba lagi nanti';

  @override
  String get mailRemoveCollectionTooltip => 'Hapus dari tersimpan';

  @override
  String get mailAddCollectionTooltip => 'Simpan surat';

  @override
  String get mailShareTooltip => 'Bagikan surat';

  @override
  String mailQixiDayNumber(int day) {
    return 'Hari ke-$day';
  }

  @override
  String get mailQixiDetailTitle => 'Surat Edisi Terbatas Qixi';

  @override
  String get mailQixiShareTooltip => 'Bagikan surat Qixi';

  @override
  String get qixiMaxThreeFriends =>
      'Dalam event ini, kamu hanya dapat memilih maksimal 3 karakter teman';

  @override
  String get qixiLoginRequired =>
      'Silakan masuk terlebih dahulu sebelum mengikuti event Qixi';

  @override
  String get qixiOutsideEventPeriod => 'Saat ini event Qixi belum berlangsung';

  @override
  String get qixiSelectAtLeastOne =>
      'Silakan pilih setidaknya satu karakter teman terlebih dahulu';

  @override
  String get qixiMysteryCharacter => 'Karakter Misterius';

  @override
  String qixiOpeningStory(String characterName) {
    return '(Menjelang Qixi, galaksi yang tertidur jauh di dalam malam perlahan terbangun. Cahaya bintang yang tersebar mulai berkumpul di sepanjang cakrawala, seolah menunggu dua orang yang bersedia memenuhi janji dan menuliskan nama satu sama lain.)\n\n(Konon, Jembatan Murai hanya akan menyala bagi mereka yang benar-benar ingin bertemu. Saat namamu dan nama \"$characterName\" muncul bersama di sungai bintang, seberkas cahaya lembut menembus malam dan jatuh ke ruang obrolan yang hanya menjadi milik kalian berdua.)\n\n(Mulai saat ini, kalian memiliki sebuah \"Janji Tiga Hari Qixi\". Harinya tidak perlu berurutan, dan kalian juga tidak perlu menyiapkan pengakuan cinta yang besar. Selama event berlangsung, cukup kembali ke sini pada tiga hari yang berbeda dan bagikan sebuah sapaan, perasaanmu, atau satu hal kecil yang terjadi hari ini.)\n\n(Setiap pertemuan yang berhasil akan menyalakan satu cahaya bintang di Jembatan Murai. Setelah ketiga cahaya bintang menyala, perasaan dan kenangan yang tersebar dalam percakapan kalian akan berubah menjadi sebuah surat terbatas Qixi yang ditulis khusus untukmu setelah hari ketiga yang diselesaikan berakhir.)\n\n(Saat ini, cahaya bintang pertama telah turun. Di ujung lain Jembatan Murai, \"$characterName\" tampaknya juga telah menerima janji ini.)\n\n——Janji Tiga Hari Qixi dimulai sekarang.';
  }

  @override
  String get qixiRoomOpenedLastMessage => 'Janji Tiga Hari Qixi telah dimulai';

  @override
  String get qixiCompanionSlotsFull =>
      'Semua slot pendamping Qixi telah dipilih';

  @override
  String get qixiSingleRoomOpened => 'Ruang obrolan khusus Qixi telah dibuka';

  @override
  String qixiMultipleRoomsOpened(int count) {
    return '$count ruang obrolan khusus Qixi telah dibuka';
  }

  @override
  String get qixiCreateRoomFailed =>
      'Gagal membuat ruang obrolan Qixi. Silakan coba lagi nanti';

  @override
  String get qixiEventStartsAt => 'Event dimulai pada 8/19 pukul 00:00';

  @override
  String get qixiEventActiveUntil =>
      'Event sedang berlangsung · Berakhir 8/26 pukul 23:59';

  @override
  String get qixiEventEnded => 'Event Qixi kali ini telah berakhir';

  @override
  String get qixiEventHeroTitle =>
      'Qixi Lovey Time · Bersamamu Menuju Jembatan Murai';

  @override
  String get qixiCharacterSelected => 'Dipilih';

  @override
  String get qixiFriendListLoadFailed =>
      'Gagal memuat daftar teman. Silakan coba lagi nanti';

  @override
  String get qixiNoFriendCharacters => 'Kamu belum memiliki karakter teman';

  @override
  String get qixiNoFriendCharactersHint =>
      'Temui dulu karakter yang kamu sukai, lalu kembali dan seberangi Jembatan Murai bersama!';

  @override
  String get qixiLoadingCharacter => 'Memuat data karakter……';

  @override
  String get qixiEventPageTitle => 'Event Terbatas Qixi';

  @override
  String get qixiEventRules =>
      'Selama event berlangsung, pilih 3 tanggal yang berbeda, kirim pesan di ruang obrolan khusus Qixi, dan berhasil menerima balasan dari karakter untuk menyalakan satu cahaya dari tiga hari. Surat terbatas akan dikirim setelah hari ketiga yang diselesaikan berakhir. Tanggal event dan progres harian mengikuti Waktu Taiwan (UTC+8).';

  @override
  String qixiSelectCompanions(int count) {
    return 'Pilih Pendamping ($count/3)';
  }

  @override
  String get qixiSelectionLockedHint =>
      'Kamu dapat memilih maksimal 3 karakter yang telah ditambahkan sebagai teman. Setelah dipilih, mereka tidak dapat diganti.';

  @override
  String get qixiConfirmCompanions => 'Konfirmasi Pendamping';

  @override
  String get encounterDailyQuote1 =>
      'Hari ini, mungkin ada kisah baru yang menunggumu.';

  @override
  String get encounterDailyQuote2 =>
      'Hari ini, biarkan hatimu berbicara lebih dulu.';

  @override
  String get encounterDailyQuote3 =>
      'Hari ini, mungkin ada seseorang yang sedang menunggu untuk bertemu denganmu.';

  @override
  String get encounterDailyQuote4 =>
      'Hari ini, cobalah melangkah masuk ke sebuah kisah baru.';

  @override
  String get encounterDailyQuote5 =>
      'Degup seperti apa yang akan kamu temui hari ini?';

  @override
  String get encounterDailyQuote6 =>
      'Hari ini, sisakan sedikit harapan untuk dirimu sendiri.';

  @override
  String get encounterDailyQuote7 =>
      'Hari ini, sebuah pertemuan baru sedang dimulai.';

  @override
  String get encounterDailyQuote8 =>
      'Hari ini, mungkin takdir membawa sedikit kejutan untukmu.';

  @override
  String get encounterDailyQuote9 =>
      'Hari ini, biarkan sebuah pertemuan dimulai perlahan.';

  @override
  String get encounterDailyQuote10 =>
      'Hari ini, mungkin ada seseorang yang membuatmu berhenti sejenak.';

  @override
  String get encounterDailyQuote11 => 'Siapa yang ingin kamu temui hari ini?';

  @override
  String get encounterDailyQuote12 =>
      'Hari ini, jangan lewatkan ikatan yang perlahan mendekat.';

  @override
  String get encounterJoinedToday => 'Bergabung dengan Lovey Time Hari Ini';

  @override
  String get encounterPopularChats => 'Banyak Dibicarakan Akhir-Akhir Ini';

  @override
  String get qixiBannerActiveUntil =>
      'Waktu Terbatas · Hingga 8/26 pukul 23:59';

  @override
  String get qixiBannerStartsAt => 'Terbatas Mulai 8/19';

  @override
  String get encounterRecentlyArrived => 'Baru Tiba di Lovey Time';

  @override
  String get encounterRecentlyArrivedPlain => 'Baru Tiba di Lovey Time';

  @override
  String get encounterViewMore => 'Lihat Selengkapnya';

  @override
  String get encounterLovePrompt =>
      'Kisah cinta seperti apa yang ingin kamu jalani hari ini?';

  @override
  String get encounterNoCharacters => 'Belum ada karakter';

  @override
  String get encounterAllLoveTags => 'Semua Tag Cinta';

  @override
  String get chatQixiLetterSent => 'Surat terbatas telah dikirim';

  @override
  String get chatQixiLetterPendingTonight =>
      'Ketiga cahaya bintang telah menyala · Surat akan dikirim setelah malam ini';

  @override
  String get chatQixiTodayCompleted => 'Cahaya bintang hari ini telah menyala';

  @override
  String get chatQixiTodayNotCompleted => 'Progres hari ini belum selesai';

  @override
  String get chatQixiPromiseTitle => 'Qixi Lovey Time · Janji Tiga Hari';

  @override
  String chatQixiStarProgress(int count) {
    return 'Cahaya Bintang $count/3';
  }

  @override
  String get chatQixiProgressRule =>
      'Selesaikan obrolan pada tiga hari yang berbeda untuk menyalakan cahaya bintang. Surat terbatas akan dikirim setelah hari ketiga berakhir. Progres harian dihitung berdasarkan Waktu Taiwan (UTC+8).';

  @override
  String chatQixiDayNumber(int day) {
    return 'Hari $day';
  }

  @override
  String get chatWebPurchaseUnavailable =>
      'Pembelian saat ini tidak tersedia di versi web. Gunakan aplikasi Lovey Time untuk membeli Flowers atau berlangganan.';

  @override
  String get chatAiThinkingTimeout =>
      'Sepertinya dia sedang tenggelam dalam pikirannya. Coba lagi sebentar lagi……';

  @override
  String get chatAiResponseBlocked =>
      'Sepertinya pikirannya sedikit terganggu. Coba sampaikan kembali dengan cara yang lebih lembut.';

  @override
  String get chatRecordingStartFailed =>
      'Tidak dapat memulai rekaman. Silakan coba lagi nanti.';

  @override
  String get chatRecordingPlaybackFailed =>
      'Gagal memutar rekaman. Silakan coba lagi nanti.';

  @override
  String get chatRoomNotReady =>
      'Ruang obrolan belum siap. Silakan coba lagi nanti.';

  @override
  String get chatRegenerateLimitReached =>
      'Kesempatan regenerasi hari ini sudah habis';

  @override
  String get chatTypingIndicator => 'Dia sedang mengetik……';

  @override
  String get chatRegenerateCountSyncFailed =>
      'Regenerasi berhasil, tetapi jumlahnya gagal disinkronkan. Silakan muat ulang nanti.';

  @override
  String get chatRoomNotFound =>
      'Ruang obrolan untuk karakter ini tidak ditemukan';

  @override
  String get momentsSearchTooltip => 'Cari di Dinding Momen';

  @override
  String get momentsCreatorNotFound => 'Informasi kreator ini tidak ditemukan';

  @override
  String get momentCommentLoadFailed =>
      'Gagal memuat komentar. Silakan coba lagi nanti';

  @override
  String get momentCollapseReplies => 'Tutup balasan';

  @override
  String momentViewOtherReplies(int count) {
    return 'Lihat $count balasan lainnya';
  }

  @override
  String get momentSwitchCommentIdentity => 'Ganti identitas komentar';

  @override
  String get momentSendCommentTooltip => 'Kirim komentar';

  @override
  String get momentShareCharactersLoadFailed =>
      'Gagal memuat karakter chat. Silakan coba lagi nanti';

  @override
  String get momentReportLoginRequired =>
      'Silakan masuk terlebih dahulu sebelum melaporkan postingan ini';

  @override
  String get momentReportSubmitted =>
      'Laporan telah dikirim. Kami akan meninjaunya';

  @override
  String get momentSelectShareCharacter =>
      'Pilih karakter yang pernah kamu ajak mengobrol untuk membagikan postingan ini';

  @override
  String get momentTagCharacterUnavailable =>
      'Tag ini tidak terhubung ke profil karakter';

  @override
  String get momentCharacterNotFound => 'Data karakter tidak ditemukan';

  @override
  String get appUpdateTitle => 'Versi baru tersedia';

  @override
  String get appUpdateMessage =>
      'Versi baru LoveyDovey telah tersedia. Perbarui sekarang untuk mendapatkan fitur dan perbaikan terbaru.';

  @override
  String get appUpdateLater => 'Nanti';

  @override
  String get appUpdateGo => 'Perbarui sekarang';

  @override
  String get appUpdateCurrentVersion => 'Versi saat ini';

  @override
  String get appUpdateLatestVersion => 'Versi terbaru';

  @override
  String get appUpdateStoreOpenFailed =>
      'Toko tidak dapat dibuka saat ini. Silakan coba lagi nanti.';

  @override
  String get auth_error_requires_recent_login =>
      'Sesi login Anda telah berakhir. Silakan login kembali sebelum mengubah kata sandi.';

  @override
  String get auth_error_too_many_requests =>
      'Terlalu banyak percobaan. Silakan coba lagi nanti.';

  @override
  String get auth_error_network_failed =>
      'Koneksi jaringan saat ini tidak stabil. Silakan coba lagi nanti.';

  @override
  String get change_password_failed =>
      'Gagal mengubah kata sandi. Silakan coba lagi nanti.';

  @override
  String get change_password_account_not_found =>
      'Akun yang sedang login tidak ditemukan. Silakan login kembali dan coba lagi.';

  @override
  String get change_password_not_password_account =>
      'Akun ini tidak menggunakan login dengan email dan kata sandi, sehingga kata sandinya tidak dapat diubah di sini.';

  @override
  String get change_password_same_as_current =>
      'Kata sandi baru tidak boleh sama dengan kata sandi saat ini.';

  @override
  String get change_password_success_title => 'Kata Sandi Diperbarui';

  @override
  String get change_password_success_message =>
      'Kata sandi baru telah berhasil diatur. Gunakan kata sandi baru saat login berikutnya.';

  @override
  String get change_password_title => 'Ubah Kata Sandi';

  @override
  String get change_password_security_title => 'Keamanan Akun';

  @override
  String get change_password_description =>
      'Masukkan kata sandi saat ini untuk memverifikasi identitas Anda, lalu atur kata sandi login yang baru.';

  @override
  String get change_password_current_label => 'Kata Sandi Saat Ini';

  @override
  String get change_password_current_required => 'Masukkan kata sandi saat ini';

  @override
  String get change_password_new_label => 'Kata Sandi Baru';

  @override
  String get change_password_new_required => 'Masukkan kata sandi baru';

  @override
  String get change_password_new_min_length =>
      'Kata sandi baru harus terdiri dari minimal 6 karakter';

  @override
  String get change_password_confirm_label => 'Konfirmasi Kata Sandi Baru';

  @override
  String get change_password_confirm_required =>
      'Masukkan kembali kata sandi baru';

  @override
  String get change_password_mismatch =>
      'Kata sandi baru yang dimasukkan tidak cocok';

  @override
  String get change_password_hint =>
      'Kata sandi harus terdiri dari minimal 6 karakter. Setelah diubah, gunakan kata sandi baru saat login kembali di perangkat lain.';

  @override
  String get character_npc_add => '＋ Tambah Karakter Pendukung';

  @override
  String character_npc_added_count(int count) {
    return 'Karakter pendukung yang ditambahkan: $count';
  }

  @override
  String get character_npc_unnamed => 'Karakter Pendukung Tanpa Nama';

  @override
  String get character_npc_title => 'Pengaturan Karakter Pendukung';

  @override
  String get character_npc_description =>
      'Buat karakter penting yang akan muncul dalam cerita agar dunia karakter terasa lebih lengkap.';

  @override
  String get character_npc_empty_title => 'Belum Ada Karakter Pendukung';

  @override
  String get character_npc_empty_description =>
      'Setelah ditambahkan, Anda dapat melihat, mengedit, dan mengelola pengaturan karakter pendukung di sini.';

  @override
  String character_npc_age(String age) {
    return '$age tahun';
  }

  @override
  String character_npc_relationship_with_main(String relationship) {
    return 'Hubungan dengan karakter utama: $relationship';
  }

  @override
  String get character_management_login_required =>
      'Silakan login terlebih dahulu';

  @override
  String get character_management_character_tab => 'Karakter';

  @override
  String get character_management_creator_tab => 'Kreator';

  @override
  String get character_management_blocked_characters_empty =>
      'Karakter yang Anda hentikan kontaknya akan muncul di sini.';

  @override
  String get character_management_blocked_creators_load_failed =>
      'Gagal memuat kreator yang diblokir';

  @override
  String get character_management_blocked_creators_empty =>
      'Kreator yang Anda blokir akan muncul di sini.';

  @override
  String get character_management_creator_fallback => 'Kreator';

  @override
  String get character_management_blocked_creator_status => 'Kreator Diblokir';

  @override
  String get character_management_blocked_creator_description =>
      'Karakter publik dan karakter baru yang mereka tambahkan tidak akan muncul dalam rekomendasi.';

  @override
  String get character_management_unblock_creator_title =>
      'Buka Blokir Kreator';

  @override
  String character_management_unblock_creator_confirm(String creatorName) {
    return 'Yakin ingin membuka blokir “$creatorName”?\n\nSetelah blokir dibuka, kreator ini dan karakternya mungkin muncul kembali dalam rekomendasi. Karakter yang sebelumnya Anda blokir secara terpisah akan tetap diblokir.';
  }

  @override
  String character_management_unblock_creator_success(String creatorName) {
    return 'Blokir “$creatorName” telah dibuka';
  }

  @override
  String get character_management_unblock_creator_failed =>
      'Gagal membuka blokir. Silakan coba lagi nanti';

  @override
  String get character_management_title => 'Kelola Karakter';

  @override
  String get character_management_subtitle =>
      'Kelola karakter yang telah Anda hentikan kontaknya';

  @override
  String get character_management_character_fallback => 'Karakter';

  @override
  String get character_management_blocked_character_status =>
      'Kontak Dihentikan';

  @override
  String get character_management_blocked_character_description =>
      'Percakapan dan notifikasi akan dihentikan tanpa menghapus data terkait.';

  @override
  String character_management_unblock_character_confirm(String charName) {
    return 'Yakin ingin membuka blokir “$charName”? Setelah blokir dibuka, konten terkait mungkin muncul kembali.';
  }

  @override
  String get creator_follow_following_title => 'Kreator yang Saya Ikuti';

  @override
  String get creator_follow_followers_title => 'Pemain yang Mengikuti Saya';

  @override
  String creator_follow_load_failed(String error) {
    return 'Gagal memuat: $error';
  }

  @override
  String get creator_follow_empty_following_title => 'Belum Mengikuti Kreator';

  @override
  String get creator_follow_empty_followers_title => 'Belum Ada Pengikut';

  @override
  String get creator_follow_empty_following_description =>
      'Ikuti kreator yang Anda sukai melalui profil karakter atau Lokakarya Kreator.';

  @override
  String get creator_follow_empty_followers_description =>
      'Pemain yang mengikuti Anda akan muncul di sini.';

  @override
  String get creator_follow_unknown_player => 'Pemain Tidak Dikenal';

  @override
  String creator_follow_player_id(String playerId) {
    return 'ID: $playerId';
  }

  @override
  String get creator_follow_no_player_id => 'ID pemain belum diatur';

  @override
  String get creator_follow_following => 'Mengikuti';

  @override
  String get creator_follow_unfollow_title => 'Berhenti Mengikuti';

  @override
  String get creator_follow_unfollow_confirm =>
      'Yakin ingin berhenti mengikuti kreator ini?';

  @override
  String get creator_follow_unfollow => 'Berhenti Mengikuti';

  @override
  String interaction_history_load_failed(String error) {
    return 'Gagal memuat: $error';
  }

  @override
  String get creator_profile_report_creator => 'Laporkan Kreator';

  @override
  String get creator_profile_block_creator => 'Blokir Kreator';

  @override
  String get creator_profile_report_login_required =>
      'Silakan login sebelum melaporkan kreator';

  @override
  String get creator_profile_report_self_not_allowed =>
      'Anda tidak dapat melaporkan profil kreator milik sendiri';

  @override
  String creator_profile_report_reason_prompt1(String creatorName) {
    return 'Pilih alasan untuk melaporkan “$creatorName”:';
  }

  @override
  String get creator_profile_report_reason_inappropriate =>
      'Konten tidak pantas atau melanggar aturan';

  @override
  String get creator_profile_report_reason_harassment =>
      'Pelecehan, serangan, atau konten kebencian';

  @override
  String get creator_profile_report_reason_impersonation =>
      'Penyamaran atau identitas palsu';

  @override
  String get creator_profile_report_reason_spam =>
      'Spam atau promosi berbahaya';

  @override
  String get creator_profile_report_success =>
      'Laporan telah diterima. Terima kasih telah memberi tahu kami';

  @override
  String get creator_profile_report_failed =>
      'Gagal mengirim laporan. Silakan coba lagi nanti';

  @override
  String get creator_profile_block_login_required =>
      'Silakan login sebelum memblokir kreator';

  @override
  String get creator_profile_block_self_not_allowed =>
      'Anda tidak dapat memblokir diri sendiri';

  @override
  String creator_profile_block_confirm(String creatorName) {
    return 'Yakin ingin memblokir “$creatorName”?\n\nSetelah diblokir, Anda tidak akan lagi melihat profil publik kreator ini. Karakter publik yang telah dibuatnya juga akan ditambahkan ke daftar blokir Anda.';
  }

  @override
  String get creator_profile_block_confirm_button => 'Konfirmasi Blokir';

  @override
  String creator_profile_block_success(String creatorName) {
    return '“$creatorName” telah diblokir';
  }

  @override
  String get creator_profile_block_failed =>
      'Gagal memblokir. Silakan coba lagi nanti';

  @override
  String get creator_scene_edit_title_edit => 'Edit Adegan';

  @override
  String get creator_scene_edit_title_add => 'Tambah Adegan';

  @override
  String get creator_scene_edit_heading_edit => 'Sesuaikan awal cerita ini';

  @override
  String get creator_scene_edit_heading_add => 'Tuliskan awal cerita yang baru';

  @override
  String get creator_scene_edit_scene_title_label => 'Judul Adegan';

  @override
  String get creator_scene_edit_scene_title_hint =>
      'Contoh: Bertemu Kembali di Malam Hujan';

  @override
  String get creator_scene_edit_description_label => 'Deskripsi Adegan';

  @override
  String get creator_scene_edit_description_hint =>
      'Jelaskan waktu, tempat, hubungan, dan situasi dalam cerita.';

  @override
  String get creator_scene_edit_opening_label => 'Pembuka Karakter';

  @override
  String get creator_scene_edit_opening_hint =>
      'Tuliskan reaksi atau ucapan pertama karakter saat memasuki cerita ini.';

  @override
  String get creator_scene_edit_opening_note =>
      'Pembuka karakter akan menjadi babak pertama adegan ini. Percakapan selanjutnya akan tetap berpusat pada kepribadian asli karakter.';

  @override
  String get creator_scene_edit_save_changes => 'Simpan Perubahan';

  @override
  String get creator_scene_edit_save_scene => 'Simpan Adegan';

  @override
  String get creator_scene_edit_error_title_required =>
      'Masukkan judul adegan terlebih dahulu.';

  @override
  String get creator_scene_edit_error_description_required =>
      'Masukkan deskripsi adegan terlebih dahulu.';

  @override
  String get creator_scene_edit_error_opening_required =>
      'Masukkan pembuka karakter terlebih dahulu.';

  @override
  String get creator_scene_edit_save_failed =>
      'Gagal menyimpan. Silakan coba lagi nanti.';

  @override
  String get creator_scene_delete_title => 'Hapus Adegan?';

  @override
  String get creator_scene_delete_target_fallback => 'adegan ini';

  @override
  String creator_scene_delete_confirm(String sceneTitle) {
    return 'Yakin ingin menghapus “$sceneTitle”? Adegan yang dihapus tidak dapat dipulihkan.';
  }

  @override
  String get creator_scene_delete_failed =>
      'Gagal menghapus. Silakan coba lagi nanti.';

  @override
  String get creator_scene_empty_title => 'Belum Ada Adegan Kreator';

  @override
  String creator_scene_empty_description(String characterName) {
    return 'Tuliskan alur cerita alternatif untuk $characterName,\nagar pemain dapat memulai dari kisah yang berbeda.';
  }

  @override
  String get creator_scene_add => 'Tambah Adegan';

  @override
  String get creator_scene_unnamed => 'Adegan Tanpa Judul';

  @override
  String creator_scene_opening(String opening) {
    return 'Pembuka Karakter: $opening';
  }

  @override
  String get creator_scene_edit => 'Edit';

  @override
  String get creator_scene_delete => 'Hapus';

  @override
  String get creator_scene_title => 'Adegan Kreator';

  @override
  String get creator_scene_character_unavailable =>
      'Informasi karakter saat ini tidak dapat dimuat.';

  @override
  String get creator_scene_load_failed =>
      'Gagal memuat adegan. Silakan coba lagi nanti.';

  @override
  String get creator_scene_heading =>
      'Buat awal cerita yang berbeda untuk karakter';

  @override
  String get custom_scene_edit_heading_edit =>
      'Sesuaikan cerita yang hanya menjadi milik Anda';

  @override
  String get custom_scene_edit_heading_add =>
      'Tuliskan cerita khusus untuk ruang obrolan ini';

  @override
  String get custom_scene_edit_description_hint =>
      'Jelaskan waktu, tempat, hubungan, dan situasi yang Anda inginkan sebagai awal cerita.';

  @override
  String get custom_scene_edit_note =>
      'Adegan yang Anda buat tidak memiliki pembuka karakter yang telah ditentukan. Setelah dimulai, karakter akan memasuki cerita berdasarkan deskripsi adegan dan kepribadian aslinya.';

  @override
  String get moment_create_no_mentionable_characters =>
      'Saat ini tidak ada karakter yang dapat disebut.';

  @override
  String get moment_create_mention_my_characters => 'Sebut Karakter Saya';

  @override
  String get moment_create_no_matching_characters =>
      'Karakter yang sesuai tidak ditemukan';

  @override
  String get moment_create_my_character => 'Karakter Saya';

  @override
  String get moment_create_friend_character => 'Karakter Teman';

  @override
  String get moment_create_public_visibility_hint =>
      'Postingan akan ditampilkan di Dinding Momen';

  @override
  String get moment_create_private_visibility_hint =>
      'Hanya dapat dilihat dalam lingkup khusus';

  @override
  String get moment_create_add_image => 'Tambah Gambar';

  @override
  String get moment_create_mention_character => 'Sebut Karakter';

  @override
  String get moment_edit_content_hint => 'Bagikan perasaanmu...';

  @override
  String get moment_forward_chat_preview => '【Membagikan sebuah postingan】';

  @override
  String get feedback_image_too_large =>
      'Ukuran gambar tidak boleh melebihi 10 MB';

  @override
  String get feedback_image_pick_failed =>
      'Tidak dapat memilih gambar. Silakan coba lagi nanti';

  @override
  String get feedback_category_general => 'Masalah Umum';

  @override
  String get feedback_category_bug => 'Laporan Bug';

  @override
  String get feedback_category_suggestion => 'Saran Fitur';

  @override
  String get feedback_category_flower => 'Masalah Poin Bunga';

  @override
  String get feedback_category_payment => 'Masalah Isi Ulang / Pembayaran';

  @override
  String get feedback_category_ai_reply => 'Masalah Balasan AI';

  @override
  String get feedback_category_character_report => 'Laporkan Karakter';

  @override
  String get feedback_category_moment_report => 'Laporkan Postingan';

  @override
  String get feedback_screenshot_required_error =>
      'Lampirkan tangkapan layar untuk jenis masalah ini agar kami dapat memeriksanya';

  @override
  String get feedback_login_required =>
      'Silakan login sebelum mengirim laporan';

  @override
  String get feedback_mail_received_title =>
      '【Kasus Dibuat】Kami Telah Menerima Laporan Anda';

  @override
  String feedback_mail_received_body(String caseNumber) {
    return 'Kami telah menerima laporan Anda dan akan memeriksanya sesegera mungkin.\n\nNomor kasus: $caseNumber\n\nJika tim dukungan memiliki tanggapan lebih lanjut, Anda akan diberi tahu melalui kotak masuk LoveyDovey.';
  }

  @override
  String get feedback_submit_success =>
      'Laporan berhasil dikirim. Terima kasih atas masukan Anda!';

  @override
  String get feedback_submit_failed =>
      'Gagal mengirim. Periksa koneksi jaringan Anda dan coba lagi';

  @override
  String get feedback_category_section_title => 'Jenis Masalah';

  @override
  String get feedback_reported_content_title => 'Konten yang Dilaporkan';

  @override
  String get feedback_screenshot_required_title =>
      'Tangkapan Layar Masalah (Wajib)';

  @override
  String get feedback_image_optional_title => 'Gambar Tambahan (Opsional)';

  @override
  String get feedback_screenshot_required_description =>
      'Lampirkan tangkapan layar saat masalah terjadi agar tim kami dapat memeriksa situasi sebenarnya.';

  @override
  String get feedback_image_optional_description =>
      'Jika memiliki gambar terkait, Anda juga dapat melampirkannya untuk membantu tim kami melakukan pemeriksaan.';

  @override
  String get feedback_footer_message =>
      'Masukan Anda akan membantu kami terus meningkatkan pengalaman bermain. Terima kasih!';

  @override
  String get feedback_select_image_semantics => 'Pilih gambar laporan';

  @override
  String get feedback_opening_gallery => 'Membuka galeri…';

  @override
  String get feedback_select_image_upload =>
      'Ketuk di sini untuk memilih gambar yang akan diunggah';

  @override
  String get feedback_image_requirements =>
      'Mendukung JPG dan PNG, maksimal 10 MB per gambar';

  @override
  String get feedback_submitting_semantics => 'Mengirim';

  @override
  String get feedback_submit_semantics => 'Kirim laporan';

  @override
  String get feedback_submit_button => 'Kirim';

  @override
  String get feedback_remove_image => 'Hapus Gambar';

  @override
  String get feedback_selected_image => 'Gambar Dipilih';

  @override
  String get feedback_change_image => 'Ganti';

  @override
  String get profile_backpack_title => 'Ransel dan Hak Istimewa Eksklusif Saya';

  @override
  String get profile_backpack_total_spent => 'Total Ikatan Romantis Saat Ini';

  @override
  String profile_backpack_total_spent_amount(int amount) {
    return 'NT\$ $amount';
  }

  @override
  String get profile_backpack_physical_gift_status =>
      'Status Pembukaan Kotak Hadiah Fisik:';

  @override
  String get profile_backpack_vip_gift_title =>
      '【Kekasih Tertinggi】Kotak Hadiah VIP Fisik Eksklusif';

  @override
  String get profile_backpack_vip_gift_contents =>
      'Berisi: surat tulisan tangan eksklusif + boneka karakter + surat ucapan terima kasih resmi';

  @override
  String get profile_backpack_edit_shipping_info =>
      'Ubah Informasi Alamat Pengiriman';

  @override
  String get profile_backpack_unlock_shipping_info =>
      'Telah terbuka! Ketuk di sini untuk mengisi informasi pengiriman';

  @override
  String get profile_backpack_shipping_registered =>
      'Alamat pengiriman Anda berhasil didaftarkan. Kami akan segera menyiapkan hadiah Anda!';

  @override
  String profile_backpack_amount_remaining(int amount) {
    return 'Hanya perlu NT\$ $amount lagi untuk membuka hadiah fisik utama!';
  }

  @override
  String get profile_backpack_hint =>
      'Tips: Tampilan dan bingkai avatar lainnya dapat dilihat di dalam ransel.';

  @override
  String get profile_backpack_close => 'Tutup';

  @override
  String get profile_physical_gift_title =>
      '【Kekasih Tertinggi】Kotak Hadiah Fisik Terbuka';

  @override
  String get profile_physical_gift_description =>
      'Terima kasih atas dukungan luar biasa Anda untuk 「LoveyDovey」!\nSilakan isi informasi pengiriman berikut. Kami akan mengirimkan surat tulisan tangan eksklusif dan boneka karakter kepada Anda:';

  @override
  String get profile_physical_gift_recipient_name => 'Nama Lengkap Penerima';

  @override
  String get profile_physical_gift_phone => 'Nomor Telepon';

  @override
  String get profile_physical_gift_address =>
      'Alamat Pengiriman Lengkap (Termasuk Kode Pos)';

  @override
  String get profile_physical_gift_character_name =>
      'Nama Karakter yang Boneka Perwakilannya Diinginkan';

  @override
  String get profile_physical_gift_character_hint =>
      'Contoh: Masukkan nama karakter';

  @override
  String get profile_physical_gift_fill_later => 'Isi Nanti';

  @override
  String get profile_physical_gift_required_error =>
      'Lengkapi informasi pengiriman dan masukkan nama karakter pilihan Anda!';

  @override
  String get profile_physical_gift_submit_success =>
      'Informasi pengiriman berhasil dikirim! Nantikan kejutan fisik dari kami!';

  @override
  String get profile_physical_gift_confirm_submit => 'Konfirmasi Pengiriman';

  @override
  String get profile_tooltip_announcement => 'Pengumuman';

  @override
  String get profile_tooltip_settings => 'Pengaturan';

  @override
  String get profile_tooltip_backpack => 'Ransel Saya';

  @override
  String get profile_backpack_menu_title => 'Ransel Saya';

  @override
  String get profile_about_me_title => 'Tentang Saya';

  @override
  String get profile_tab_bio_title => 'Perkenalan Diri';

  @override
  String get profile_check_in_done => 'Sudah Check-in';

  @override
  String get profile_check_in => 'Check-in';

  @override
  String get profile_check_in_done_subtitle =>
      'Anda telah meninggalkan jejak hari ini';

  @override
  String get profile_check_in_not_done_subtitle => 'Belum check-in hari ini';

  @override
  String get profile_likes_label => 'Suka';

  @override
  String get profile_heartbeat_diary_subtitle =>
      'Catat setiap momen yang mendebarkan';

  @override
  String get profile_create_scene => 'Buat Adegan';

  @override
  String get profile_link_invalid => 'Format tautan tidak valid';

  @override
  String get profile_link_open_failed => 'Tautan ini tidak dapat dibuka';

  @override
  String get profile_link_default_name => 'Tautan Saya';

  @override
  String get profile_publish_moment_short => 'Tuliskan Momen Ini';

  @override
  String edit_profile_default_link_name(int index) {
    return 'Tautan Saya $index';
  }

  @override
  String get edit_profile_done => 'Selesai';

  @override
  String get edit_profile_social_links => 'Media Sosial & Tautan';

  @override
  String get edit_profile_add_link => 'Tambah Tautan';

  @override
  String get edit_profile_link_name_hint => 'Nama Tautan';

  @override
  String get edit_profile_link_url_hint => 'Masukkan Tautan';

  @override
  String get theme_name_starlight => 'Ungu Cahaya Bintang';

  @override
  String get theme_name_sakura => 'Merah Muda Sakura';

  @override
  String get theme_name_ocean => 'Biru Samudra';

  @override
  String get theme_name_sunset => 'Oranye Senja';

  @override
  String get theme_name_mint => 'Mint Hutan';

  @override
  String get theme_name_midnight => 'Mode Tengah Malam';

  @override
  String get theme_name_custom => 'Warna Kustom';

  @override
  String get theme_selection_choose_theme => 'Pilih Warna Tema';

  @override
  String get theme_selection_title => 'Ubah Suasana';

  @override
  String get theme_selection_description =>
      'Pilih warna tema yang Anda sukai agar LoveyDovey semakin mencerminkan diri Anda.';

  @override
  String get theme_selection_preview => 'Pratinjau';

  @override
  String get theme_selection_characters => 'Karakter';

  @override
  String get theme_selection_posts => 'Postingan';

  @override
  String theme_selection_previewing(String themeName) {
    return 'Pratinjau saat ini: $themeName';
  }

  @override
  String get theme_selection_apply => 'Terapkan Tema';

  @override
  String get theme_selection_restore_default => 'Pulihkan Bawaan';

  @override
  String get theme_selection_choose_color => 'Pilih Warna Khas Anda';

  @override
  String theme_selection_applied(String themeName) {
    return '“$themeName” telah diterapkan';
  }

  @override
  String get welcome_guide_help => 'Panduan Bermain';

  @override
  String get welcome_guide_start => 'Mulai Perjalanan';

  @override
  String get welcome_guide_next => 'Berikutnya';

  @override
  String get welcome_guide_welcome_title => 'Selamat Datang di 「LoveyDovey」';

  @override
  String get welcome_guide_welcome_description =>
      'Di sini, setiap pertemuan dapat menjadi kisah yang tak terlupakan. Semoga 「LoveyDovey」senantiasa menemani Anda menciptakan kenangan indah bersama.';

  @override
  String get welcome_guide_chat_title => 'Mode Obrolan';

  @override
  String get welcome_guide_chat_description =>
      '「LoveyDovey」menyediakan berbagai mode obrolan dengan pengalaman interaksi yang berbeda.';

  @override
  String get welcome_guide_daily_title => 'Mode Harian';

  @override
  String get welcome_guide_daily_description =>
      'Saling menemani, berbagi keseharian, dan menikmati obrolan santai bersama.';

  @override
  String get welcome_guide_story_title => 'Mode Cerita';

  @override
  String get welcome_guide_story_description =>
      'Majukan kisah karakter dan buka lebih banyak alur cerita serta interaksi eksklusif.';

  @override
  String get welcome_guide_immersive_title => 'Mode Imersif';

  @override
  String get welcome_guide_immersive_description =>
      'Nikmati percakapan yang lebih mendalam dan terasa nyata.';

  @override
  String get welcome_guide_chat_more =>
      'Informasi lebih lanjut mengenai mode obrolan dapat dilihat di “Bantuan Game”.';

  @override
  String get welcome_guide_encounter_title => 'Pertemuan';

  @override
  String get welcome_guide_encounter_description =>
      'Setiap karakter memiliki kepribadian, kisah, dan suara yang unik. Setelah menemukan karakter yang Anda sukai, tambahkan sebagai teman untuk mengobrol, berinteraksi, berbagi keseharian, dan menciptakan kenangan bersama.';

  @override
  String get welcome_guide_more_title => 'Lebih Banyak Konten';

  @override
  String get welcome_guide_more_description =>
      'Tersedia juga koleksi, kreator, toko, dan berbagai fitur menarik lainnya. Kunjungi “Bantuan Game” untuk mengetahui lebih lanjut.';

  @override
  String preference_selection_max_error(int count) {
    return 'Anda dapat memilih maksimal $count preferensi.';
  }

  @override
  String get preference_selection_save_failed =>
      'Preferensi Anda saat ini tidak dapat disimpan. Silakan coba lagi nanti.';

  @override
  String get preference_selection_title =>
      'Orang seperti apa yang ingin Anda temui?';

  @override
  String get preference_selection_description =>
      'Pilih 3–5 tipe yang Anda sukai agar LoveyDovey dapat mulai mengenal Anda.';

  @override
  String get preference_selection_recommendation_note =>
      'Rekomendasi akan disesuaikan secara bertahap berdasarkan interaksi Anda agar semakin sesuai dengan selera Anda.';

  @override
  String get preference_selection_selected => 'Dipilih';

  @override
  String get preference_selection_start => 'Mulai dari Sini';

  @override
  String get preference_group_personality => 'Kepribadian & Karakter';

  @override
  String get preference_group_relationship_age => 'Hubungan・Perbedaan Usia';

  @override
  String get preference_group_story => 'Suasana Cerita';

  @override
  String get preference_tag_gentle => 'Lembut';

  @override
  String get preference_tag_cold => 'Dingin';

  @override
  String get preference_tag_scheming => 'Licik';

  @override
  String get preference_tag_tsundere => 'Tsundere';

  @override
  String get preference_tag_loyal => 'Setia';

  @override
  String get preference_tag_yandere => 'Yandere';

  @override
  String get preference_tag_mysterious => 'Misterius';

  @override
  String get preference_tag_healing => 'Menenangkan';

  @override
  String get preference_tag_gap_moe => 'Kontras Tak Terduga';

  @override
  String get preference_tag_older => 'Lebih Tua';

  @override
  String get preference_tag_younger => 'Lebih Muda';

  @override
  String get preference_tag_ceo => 'CEO Dominan';

  @override
  String get preference_tag_school => 'Sekolah';

  @override
  String get preference_tag_workplace => 'Tempat Kerja';

  @override
  String get preference_tag_ancient => 'Historis';

  @override
  String get preference_tag_nonhuman => 'Nonmanusia';

  @override
  String get encounter_load_failed =>
      'Gagal memuat data pertemuan. Silakan coba lagi nanti.';

  @override
  String get encounter_no_available_characters =>
      'Belum ada karakter yang dapat ditemui';

  @override
  String get encounter_category_empty =>
      'Saat ini belum ada karakter dalam kategori ini';

  @override
  String get encounter_category_all => 'Semua';

  @override
  String get encounter_category_new_characters => 'Karakter baru';

  @override
  String get encounter_category_xianxia => 'Xianxia';

  @override
  String get encounter_category_childhood_friend => 'Teman Masa Kecil';

  @override
  String get encounter_category_master_disciple => 'Guru dan Murid';

  @override
  String get encounter_category_sweet_romance => 'Romansa Manis';

  @override
  String get encounter_category_other => 'Lainnya';

  @override
  String get character_edit_tab_character_settings => 'Pengaturan Karakter';

  @override
  String get character_edit_test => 'Uji';

  @override
  String get character_edit_supporting_basic_info => 'Informasi Dasar';

  @override
  String get character_edit_supporting_main_setting =>
      'Hubungan dengan Karakter Utama';

  @override
  String get character_edit_supporting_main_description =>
      'Jelaskan hubungan karakter pendukung ini dengan karakter utama serta perannya dalam cerita.';

  @override
  String get character_edit_banner_preview_hint =>
      'Ketuk gambar untuk melihat pratinjau ukuran penuh';

  @override
  String get character_edit_main_photo_hint =>
      'Gambar pertama akan digunakan sebagai avatar utama';

  @override
  String get character_edit_other_photos => 'Foto Karakter Lainnya';

  @override
  String get character_edit_photo_action_hint =>
      'Ketuk foto untuk melihat pratinjau; ketuk ikon pensil untuk mengedit pengaturannya';

  @override
  String character_edit_over_limit_warning(String label, String count) {
    return '$label melebihi batas $count karakter. Perbaiki sebelum dipublikasikan.';
  }

  @override
  String get memo_notification_channel_name => 'Pengingat Memo';

  @override
  String get memo_notification_channel_description =>
      'Karakter mengingatkan pemain tentang memo yang telah dijadwalkan';

  @override
  String memo_notification_title(String characterName) {
    return '$characterName Mengingatkan Anda';
  }

  @override
  String memo_notification_tsundere(String memoContent) {
    return 'Bukan berarti aku mengkhawatirkanmu. Aku hanya tidak ingin kamu lupa. Hari ini jangan lupa: $memoContent';
  }

  @override
  String memo_notification_dominant(String memoContent) {
    return 'Jadwalmu sudah kucatat. Selesaikan tepat waktu. Hari ini jangan lupa: $memoContent';
  }

  @override
  String memo_notification_yandere(String memoContent) {
    return 'Kamu tidak boleh lupa, ya. Aku akan terus mengingatnya. Hari ini jangan lupa: $memoContent';
  }

  @override
  String memo_notification_gentle(String memoContent) {
    return 'Aku khawatir kamu akan lupa karena terlalu sibuk, jadi aku ingin mengingatkanmu. Hari ini jangan lupa: $memoContent';
  }

  @override
  String memo_notification_cold(String memoContent) {
    return 'Ada sesuatu yang perlu kuingatkan. Hari ini jangan lupa: $memoContent';
  }

  @override
  String memo_notification_sunny(String memoContent) {
    return 'Hei, masih ada satu hal penting hari ini! Jangan lupa: $memoContent';
  }

  @override
  String memo_notification_lazy(String memoContent) {
    return 'Meski rasanya ingin terus rebahan, aku tetap harus mengingatkanmu. Hari ini jangan lupa: $memoContent';
  }

  @override
  String memo_notification_older(String memoContent) {
    return 'Anak baik, jangan lupakan urusanmu hari ini. Ingat: $memoContent';
  }

  @override
  String memo_notification_younger(String memoContent) {
    return 'Aku sudah mengingatnya baik-baik untukmu! Hari ini jangan lupa: $memoContent';
  }

  @override
  String memo_notification_mechanical(String memoContent) {
    return 'Pengingat diaktifkan. Tugas hari ini: $memoContent';
  }

  @override
  String memo_notification_default(String memoContent) {
    return 'Hari ini jangan lupa: $memoContent';
  }

  @override
  String get recommendation_load_failed =>
      'Rekomendasi saat ini tidak dapat dimuat. Silakan coba lagi nanti.';

  @override
  String get recommendation_reload => 'Muat Ulang';

  @override
  String get recommendation_empty =>
      'Belum ada karakter yang dapat direkomendasikan.';

  @override
  String get recommendation_title => 'Pertemuan yang Dipilih untuk Anda';

  @override
  String get recommendation_featured_title => 'Lihat Mereka Terlebih Dahulu';

  @override
  String get recommendation_featured_subtitle =>
      'Kami akan menampilkan pertemuan yang paling sesuai dengan Anda terlebih dahulu.';

  @override
  String get recommendation_matched_behavior_title =>
      'Semakin Sesuai dengan Selera Anda';

  @override
  String get recommendation_matched_initial_title =>
      'Berdasarkan Preferensi Awal Anda';

  @override
  String get recommendation_matched_behavior_subtitle =>
      'Mulai setelah hari keempat, interaksi terbaru Anda juga akan memengaruhi urutan.';

  @override
  String get recommendation_matched_initial_subtitle =>
      'Untuk saat ini, kami akan menggunakan tag yang Anda pilih di awal untuk mempersempit pilihan.';

  @override
  String get recommendation_explore_title => 'Mungkin Anda Juga Menyukainya';

  @override
  String get recommendation_explore_subtitle =>
      'Kami akan mempertahankan beberapa pilihan acak agar Anda sesekali dapat bertemu seseorang yang berbeda.';

  @override
  String get recommendation_refreshing =>
      'Menyiapkan pertemuan baru untuk Anda……';

  @override
  String get recommendation_badge_for_you => 'Untuk Anda';

  @override
  String get recommendation_badge_featured => 'Pertemuan Pilihan';

  @override
  String get recommendation_badge_explore => 'Jelajahi';

  @override
  String get recommendation_default_occupation_hint =>
      'Buka dan lihat—mungkin inilah pertemuan berikutnya yang membuat hati Anda berdebar.';

  @override
  String get recommendation_explore_fallback =>
      'Coba arah yang berbeda—mungkin justru sesuai dengan hal yang membuat hati Anda berdebar.';

  @override
  String get recommendation_behavior_hint_similar_type =>
      'Akhir-akhir ini Anda sering melihat karakter jenis ini';

  @override
  String get recommendation_behavior_hint_forming =>
      'Preferensi interaksi Anda perlahan mulai terbentuk';

  @override
  String get recommendation_behavior_hint_recent =>
      'Dipilih berdasarkan interaksi terbaru Anda';

  @override
  String recommendation_reason_liked_tags(String tags) {
    return 'Karena Anda menyukai・$tags';
  }

  @override
  String get recommendation_reason_popular =>
      'Banyak orang melihat karakter ini belakangan ini';

  @override
  String get recommendation_reason_default =>
      'Mungkin inilah pertemuan berikutnya yang tepat untuk Anda';

  @override
  String get scene_delete_title => 'Hapus Adegan?';

  @override
  String scene_delete_content(String title) {
    return 'Yakin ingin menghapus “$title”? Adegan yang dihapus tidak dapat dipulihkan.';
  }

  @override
  String get scene_unnamed => 'Adegan Tanpa Judul';

  @override
  String get scene_cancel => 'Batal';

  @override
  String get scene_delete => 'Hapus';

  @override
  String get scene_delete_failed => 'Gagal menghapus. Silakan coba lagi nanti.';

  @override
  String get scene_start_failed =>
      'Adegan saat ini tidak dapat dimulai. Silakan coba lagi nanti.';

  @override
  String get scene_end_title => 'Akhiri Adegan?';

  @override
  String get scene_end_content =>
      'Setelah adegan berakhir, Anda akan kembali ke obrolan biasa. Riwayat percakapan saat ini tidak akan dihapus.';

  @override
  String get scene_end_action => 'Akhiri Adegan';

  @override
  String get scene_ended => 'Adegan Telah Berakhir';

  @override
  String get scene_end_failed =>
      'Adegan saat ini tidak dapat diakhiri. Silakan coba lagi nanti.';

  @override
  String get scene_active_label => 'Sedang Berlangsung';

  @override
  String scene_opening(String opening) {
    return 'Pembuka Karakter: $opening';
  }

  @override
  String get scene_edit => 'Edit';

  @override
  String get scene_start => 'Mulai Adegan';

  @override
  String get scene_creator_load_failed => 'Gagal memuat adegan kreator.';

  @override
  String get scene_creator_empty_title => 'Belum Ada Adegan Kreator';

  @override
  String get scene_creator_empty_body =>
      'Kreator karakter ini belum membuat cerita tambahan.';

  @override
  String get scene_custom_load_failed => 'Gagal memuat adegan buatan sendiri.';

  @override
  String get scene_custom_empty_title => 'Anda Belum Memiliki Adegan Sendiri';

  @override
  String get scene_custom_empty_body =>
      'Buat cerita yang hanya menjadi milik Anda untuk ruang obrolan ini.';

  @override
  String get scene_add => 'Tambah Adegan';

  @override
  String get scene_title => 'Adegan';

  @override
  String get scene_tab_creator => 'Adegan Kreator';

  @override
  String get scene_tab_custom => 'Buat Sendiri';

  @override
  String get chat_book_player => 'Pemain';

  @override
  String get chat_book_title => 'Riwayat Percakapan';

  @override
  String get chat_book_export_pdf => 'Ekspor PDF';

  @override
  String get chat_book_brand => '— LoveyDovey';

  @override
  String get chat_book_change_cover => 'Ganti Sampul';

  @override
  String get chat_book_cover_subtitle =>
      'Momen Kita Bersama · Buku Kenangan Percakapan';

  @override
  String get chat_book_choose_cover => 'Pilih Sampul Buku Kenangan';

  @override
  String get chat_book_initial_story => 'Cerita Awal';

  @override
  String chat_book_transcript_title(String characterName) {
    return '$characterName · Riwayat Percakapan';
  }

  @override
  String chat_book_continuation(String name) {
    return '$name · Lanjutan';
  }

  @override
  String get chat_book_previous_page => 'Halaman Sebelumnya';

  @override
  String get chat_book_next_page => 'Halaman Berikutnya';

  @override
  String get chat_book_photo_message => '〔Foto〕';

  @override
  String get chat_book_audio_message => '〔Pesan Suara〕';

  @override
  String get chat_book_generic_message => '〔Pesan〕';

  @override
  String chat_book_export_failed(String error) {
    return 'Gagal mengekspor PDF: $error';
  }

  @override
  String email_policy_open_failed(String title) {
    return 'Tidak dapat membuka $title. Periksa koneksi jaringan Anda dan coba lagi.';
  }

  @override
  String email_policy_read_instruction(String title) {
    return 'Buka dan baca $title selengkapnya terlebih dahulu. Setelah selesai, kembali ke 「LoveyDovey」dan ketuk “Saya Telah Membaca dan Menyetujui”.';
  }

  @override
  String get email_policy_opening => 'Membuka……';

  @override
  String email_policy_read_full(String title) {
    return 'Baca $title Selengkapnya';
  }

  @override
  String email_policy_opened_ready(String title) {
    return '$title telah dibuka. Anda kini dapat mengonfirmasi persetujuan.';
  }

  @override
  String email_policy_not_opened(String title) {
    return '$title belum dibuka.';
  }

  @override
  String get email_policy_cancel_login => 'Batalkan Login';

  @override
  String get email_policy_agree => 'Saya Telah Membaca dan Menyetujui';

  @override
  String get email_policy_status_check_failed =>
      'Status persetujuan saat ini tidak dapat diverifikasi. Silakan coba lagi nanti.';

  @override
  String get email_policy_login_notice =>
      'Saat login pertama kali atau ketika ketentuan diperbarui, Anda akan diminta membaca dan menyetujui Ketentuan Layanan serta Kebijakan Privasi.';

  @override
  String get email_policy_refresh => 'Segarkan';

  @override
  String get email_policy_page_load_failed => 'Gagal Memuat Halaman';

  @override
  String get email_policy_check_network =>
      'Periksa koneksi jaringan Anda dan coba lagi.';

  @override
  String get email_policy_reload => 'Muat Ulang';

  @override
  String get login_method_info_google_title => 'Login Cepat dengan Google';

  @override
  String get login_method_info_apple_title => 'Login dengan Apple';

  @override
  String get login_method_info_facebook_title => 'Login dengan Facebook';

  @override
  String get login_method_info_email_title => 'Akun LoveyDovey (Email)';

  @override
  String get login_method_info_email_provider => 'Akun LoveyDovey (Email)';

  @override
  String login_method_info_content(String providerName) {
    return 'Login ke 「LoveyDovey」menggunakan $providerName.\n\nHarap diperhatikan:\n\n• $providerName dan metode login lainnya menggunakan sistem akun yang berbeda.\n\n• Jika Anda membuat akun menggunakan $providerName, silakan terus login dengan metode yang sama.\n\n• Data karakter, riwayat obrolan, dan konten yang dibeli tidak dibagikan dengan metode login lainnya.\n\nKami menyarankan agar Anda terus menggunakan metode login yang sama setelah login pertama untuk menghindari pembuatan akun berbeda yang datanya tidak dapat dibagikan.';
  }

  @override
  String get login_method_info_got_it => 'Mengerti';

  @override
  String creator_studio_delete_failed(String error) {
    return 'Gagal menghapus: $error';
  }

  @override
  String get creator_studio_subtitle =>
      'Simpan inspirasi, atur karakter, dan selesaikan karya Anda secara perlahan';

  @override
  String creator_studio_load_failed(String error) {
    return 'Gagal memuat studio: $error';
  }

  @override
  String get creator_studio_add_character => 'Tambah Karakter';

  @override
  String get creator_studio_public_title => 'Karakter Publik';

  @override
  String get creator_studio_public_subtitle =>
      'Telah diterbitkan dan dapat ditemukan pemain lain';

  @override
  String get creator_studio_public_empty => 'Belum ada karakter publik';

  @override
  String get creator_studio_private_title => 'Karakter Privat';

  @override
  String get creator_studio_private_subtitle => 'Hanya dapat dilihat oleh Anda';

  @override
  String get creator_studio_private_empty => 'Belum ada karakter privat';

  @override
  String get creator_studio_draft_title => 'Draf';

  @override
  String get creator_studio_draft_subtitle => 'Karya yang belum selesai';

  @override
  String get creator_studio_draft_empty => 'Belum ada draf yang belum selesai';

  @override
  String get creator_studio_draft_empty_title => 'Belum Ada Draf di Sini';

  @override
  String get creator_studio_draft_empty_hint =>
      'Saat inspirasi muncul, catatlah terlebih dahulu di sini';

  @override
  String get creator_studio_status_public => 'Publik';

  @override
  String get creator_studio_status_private => 'Privat';

  @override
  String get creator_studio_status_draft => 'Draf';

  @override
  String get creator_studio_character_load_failed =>
      'Gagal memuat data karakter';

  @override
  String get creator_studio_delete_draft_tooltip => 'Hapus Draf';

  @override
  String get creator_studio_unnamed_creator => 'Kreator Tanpa Nama';

  @override
  String get creator_studio_no_bio => 'Belum mengisi perkenalan diri';

  @override
  String get chat_input_tools => 'Fitur';

  @override
  String get chat_input_expand_tools => 'Tampilkan Fitur';

  @override
  String get chat_input_stop => 'Hentikan';

  @override
  String get chat_input_send => 'Kirim';

  @override
  String get chat_side_menu_section_chat => 'Obrolan';

  @override
  String get chat_side_menu_section_relationship => 'Hubungan';

  @override
  String get chat_side_menu_section_memory => 'Kelola Ingatan';

  @override
  String get character_navigator_confidential_title => 'Berkas Rahasia';

  @override
  String get character_navigator_unavailable_message =>
      'Karakter ini mungkin telah dijadikan privat, ditarik dari platform, diarsipkan karena pelanggaran, atau dihapus.';

  @override
  String get character_navigator_got_it => 'Mengerti';

  @override
  String get character_navigator_load_failed_title => 'Gagal Memuat';

  @override
  String get character_navigator_load_failed_message =>
      'Data karakter untuk sementara tidak dapat dimuat. Silakan coba lagi nanti.';

  @override
  String get character_navigator_confirm => 'OK';

  @override
  String get character_profile_add_bookmark => 'Simpan Karakter';

  @override
  String get character_profile_remove_bookmark => 'Hapus dari Tersimpan';

  @override
  String get character_profile_pronoun_female => 'Dia';

  @override
  String get character_profile_pronoun_male => 'Dia';

  @override
  String get character_profile_pronoun_neutral => 'Mereka';

  @override
  String get chat_home_pin_limit_reached =>
      'Anda dapat menyematkan maksimal 3 obrolan. Lepaskan sematan obrolan lain terlebih dahulu.';

  @override
  String get chat_home_pinned_success => 'Obrolan Disematkan';

  @override
  String get chat_home_unpinned_success => 'Sematan Dilepas';

  @override
  String chat_home_pin_update_failed(String error) {
    return 'Gagal memperbarui status sematan: $error';
  }

  @override
  String get chat_home_unpin => 'Lepas Sematan';

  @override
  String get chat_home_pin => 'Sematkan Obrolan';

  @override
  String chat_home_time_label(String time) {
    return 'Waktu: $time';
  }

  @override
  String get main_check_in_already_done => 'Anda sudah check-in hari ini';

  @override
  String get nav_recommend => 'Rekomendasi';

  @override
  String get moments_auto_reply_title =>
      'Izinkan AI Membalas Postingan Pemain Secara Otomatis';

  @override
  String get moments_auto_reply_description =>
      'Jika diaktifkan, sistem dapat memilih karakter ini untuk membalas postingan pemain.';

  @override
  String get mailOriginalQuestionLabel => 'Pertanyaan awal Anda';

  @override
  String get hidden_moments_empty_hint =>
      'Belum ada postingan yang disembunyikan';

  @override
  String get moment_search_unavailable =>
      'Pencarian untuk sementara tidak tersedia. Silakan coba lagi nanti.';

  @override
  String get moment_search_hint =>
      'Cari postingan publik, karakter, atau kreator';

  @override
  String get moment_search_instruction =>
      'Masukkan isi postingan, nama karakter, atau nama kreator';

  @override
  String get moment_search_no_results =>
      'Postingan publik terkait tidak ditemukan';

  @override
  String get settingsErrorTitle => 'Terjadi Kesalahan';

  @override
  String get settingsChangePasswordSubtitle =>
      'Verifikasi kata sandi saat ini, lalu atur kata sandi login yang baru';

  @override
  String get settingsCreatorGuidelines => 'Pedoman Kreator';

  @override
  String get settingsPlayGuide => 'Panduan Bermain';

  @override
  String get language_selection_subtitle =>
      'Pilih bahasa yang biasa Anda gunakan';

  @override
  String get search_character_hint =>
      'Cari karakter, kreator, pekerjaan, atau tag';

  @override
  String get search_character_clear => 'Hapus';

  @override
  String get search_character_recent => 'Pencarian Terbaru';

  @override
  String get search_character_load_failed =>
      'Gagal memuat data pencarian. Silakan coba lagi nanti.';

  @override
  String get search_character_popular => 'Sedang Populer';

  @override
  String search_character_result_count(int count) {
    return 'Ditemukan $count karakter';
  }

  @override
  String get shop_tab_monthly => 'Paket Bulanan';

  @override
  String shop_joined_days(int days) {
    return 'Anda telah bersama LoveyDovey selama $days hari';
  }

  @override
  String get shop_vip_tier_1_title => 'Cinta pada Pandangan Pertama';

  @override
  String get shop_vip_tier_1_reward => '20 Poin Bunga + Gelar Pemula Eksklusif';

  @override
  String get shop_vip_tier_2_title => 'Debaran Cahaya';

  @override
  String get shop_vip_tier_2_reward =>
      'Bingkai Avatar Eksklusif 【Debaran Cahaya】';

  @override
  String get shop_vip_tier_3_title => 'Bisikan Langit Berbintang';

  @override
  String get shop_vip_tier_3_reward =>
      'Gelembung Obrolan Eksklusif + 50 Poin Bunga';

  @override
  String get shop_vip_tier_4_title => 'Senja Romantis';

  @override
  String get shop_vip_tier_4_reward => 'Ikon Aplikasi Eksklusif';

  @override
  String get shop_vip_tier_5_title => 'Jantung Berdebar';

  @override
  String get shop_vip_tier_5_reward =>
      'Efek Ketuk Layar (Lottie) + 100 Poin Bunga';

  @override
  String get shop_vip_tier_6_title => 'Janji Abadi';

  @override
  String get shop_vip_tier_6_reward =>
      'Bingkai Avatar Animasi Tingkat Lanjut + 200 Poin Bunga';

  @override
  String get shop_vip_tier_7_title => 'Pertemuan Jiwa';

  @override
  String get shop_vip_tier_7_reward =>
      'Efek Gelembung Obrolan Animasi + Gelar Tingkat Lanjut Eksklusif';

  @override
  String get shop_vip_tier_8_title => 'Setia Hanya Untukmu';

  @override
  String get shop_vip_tier_8_reward =>
      'Papan Nama Animasi Premium + 500 Poin Bunga';

  @override
  String get shop_vip_tier_9_title => 'Galaksi Gemerlap';

  @override
  String get shop_vip_tier_9_reward =>
      'Efek Masuk Lottie Eksklusif + Dukungan Pelanggan Khusus';

  @override
  String get shop_vip_tier_10_title => 'Kekasih Tertinggi';

  @override
  String get shop_vip_tier_10_reward =>
      '【Kotak Hadiah VIP Fisik Eksklusif】 (Surat Tulisan Tangan + Boneka Karakter)';

  @override
  String get shop_vip_total_bond => 'Total Ikatan Romantis';

  @override
  String get shop_vip_all_unlocked =>
      'Anda telah membuka semua hak istimewa premium!';

  @override
  String shop_vip_next_unlock(int amount) {
    return 'Isi ulang NT\$ $amount lagi untuk membuka tingkat berikutnya';
  }

  @override
  String get call_connecting => 'Menghubungkan panggilan...';

  @override
  String get call_listening_auto_send =>
      'Mendengarkan... (Akan dikirim otomatis setelah Anda selesai berbicara)';

  @override
  String get call_listening_release_to_send =>
      'Mendengarkan... (Lepaskan untuk mengirim)';

  @override
  String call_sending_transcript(String text) {
    return ' $text\n\n(Mengirim...)';
  }

  @override
  String get help_translation_fallback =>
      'Panduan bermain belum tersedia dalam bahasa ini. Untuk sementara, panduan akan ditampilkan dalam bahasa Tionghoa Tradisional.';

  @override
  String get help_all_categories => 'Semua';

  @override
  String get help_subtitle_companion => 'Fitur harian dan alat bantu praktis';

  @override
  String get help_subtitle_ai_chat => 'Obrolan, suara, dan interaksi pintar';

  @override
  String get help_subtitle_creation => 'Pengaturan karakter dan fitur kreasi';

  @override
  String get help_subtitle_explore => 'Jelajahi karakter dan konten game';

  @override
  String get help_subtitle_care =>
      'Kebersamaan yang hangat dan perhatian sehari-hari';

  @override
  String get help_subtitle_general => 'Fitur umum dan petunjuk penggunaan';

  @override
  String get chat_interact_fun => 'Aktivitas Seru';

  @override
  String get memo_notification_permission_missing =>
      'Izin notifikasi belum diaktifkan. Memo akan tetap disimpan, tetapi pengingat sistem tidak akan ditampilkan.';

  @override
  String memo_saved_with_reminder(String characterName) {
    return 'Memo telah disimpan. $characterName akan mengingatkanmu!';
  }

  @override
  String get memo_saved_without_notification =>
      'Memo telah disimpan, tetapi izin notifikasi belum diaktifkan.';

  @override
  String memo_updated_with_reminder(String characterName) {
    return 'Memo telah diperbarui. $characterName akan mengingatkanmu!';
  }

  @override
  String get memo_updated_without_notification =>
      'Memo telah diperbarui, tetapi izin notifikasi saat ini belum diberikan.';

  @override
  String memo_load_error(String error) {
    return 'Terjadi kesalahan saat memuat data: $error';
  }

  @override
  String get story_summary_content_required => 'Isi cerita tidak boleh kosong';

  @override
  String get story_summary_edit_hint => 'Tuliskan kisah kalian...';

  @override
  String get profile_section_basic_info => 'Informasi Dasar';

  @override
  String get profile_section_about_me => 'Tentang Saya';

  @override
  String get dice_duel_you => 'Kamu';

  @override
  String get dice_duel_result_saved => 'Hasil duel telah disimpan!';

  @override
  String get dice_duel_rolling => 'Mengumpulkan energi kosmik...';

  @override
  String get butterfly_loading_connecting => 'Terhubung dengan waktu...';

  @override
  String get character_block_login_required =>
      'Silakan masuk sebelum memblokir karakter';

  @override
  String get character_block_self_forbidden =>
      'Kamu tidak dapat memblokir karakter buatanmu sendiri';

  @override
  String get character_block_title => 'Blokir Karakter';

  @override
  String character_block_confirm_message(String characterName) {
    return 'Yakin ingin memblokir “$characterName”?\n\nSetelah diblokir, karakter ini tidak akan muncul lagi dalam konten rekomendasi seperti Pertemuan dan Momen.';
  }

  @override
  String get character_block_confirm => 'Konfirmasi Blokir';

  @override
  String character_block_success(String characterName) {
    return '“$characterName” telah diblokir';
  }

  @override
  String get character_block_failed =>
      'Gagal memblokir karakter. Silakan coba lagi nanti';

  @override
  String get character_unblock_success => 'Karakter telah dibuka blokirnya';

  @override
  String get character_unblock_failed =>
      'Gagal membuka blokir karakter. Silakan coba lagi nanti';

  @override
  String get character_report_login_required =>
      'Silakan masuk sebelum melaporkan karakter';

  @override
  String get character_report_self_forbidden =>
      'Kamu tidak dapat melaporkan karakter buatanmu sendiri';

  @override
  String get character_report_submitted =>
      'Laporan telah dikirim. Kami akan meninjaunya';

  @override
  String get character_report_open_failed =>
      'Tidak dapat membuka halaman pelaporan. Silakan coba lagi nanti';

  @override
  String chat_loader_error(String error) {
    return 'Gagal memuat: $error';
  }

  @override
  String get announcement_connection_failed =>
      'Koneksi gagal. Silakan coba lagi nanti';

  @override
  String get announcement_latest => 'Terbaru';

  @override
  String announcement_published_at(String date) {
    return 'Tanggal diterbitkan: $date';
  }

  @override
  String get announcement_operations_team => 'Tim Operasional LoveyDovey';

  @override
  String get legal_creator_guidelines => 'Pedoman Kreator';

  @override
  String get legal_refresh => 'Segarkan';

  @override
  String get legal_page_load_failed => 'Gagal memuat halaman';

  @override
  String get legal_check_connection_retry =>
      'Periksa koneksi internet Anda, lalu coba lagi.';

  @override
  String get legal_reload => 'Muat Ulang';

  @override
  String get chat_web_purchase_unavailable =>
      'Pembelian saat ini tidak tersedia di versi web. Gunakan aplikasi LoveyDovey untuk membeli Poin Bunga atau berlangganan.';

  @override
  String get chat_dont_show_again => 'Jangan tampilkan lagi';

  @override
  String get chat_menu_save_transcript => 'Simpan Riwayat Obrolan';

  @override
  String get chat_menu_reply_model => 'Model Respons';

  @override
  String get chat_reply_model_menu_tip =>
      'Model respons telah dipindahkan! Sekarang kamu dapat menemukannya di menu kanan atas.';

  @override
  String get defaultProfileName => 'Profil Default';

  @override
  String get creator_social_links_manage => 'Kelola Tautan Sosial';

  @override
  String get creator_social_links_title => 'Tautan Pribadi dan Sosial';

  @override
  String get creator_social_links_hint =>
      'Tambahkan tautan yang ingin ditampilkan secara publik di halaman kreatormu. Kolom yang kosong tidak akan ditampilkan.';

  @override
  String get creator_social_links_website => 'Situs Web Pribadi';

  @override
  String get creator_social_links_saved => 'Tautan sosial telah disimpan';

  @override
  String get creator_social_links_load_failed =>
      'Gagal memuat tautan sosial. Silakan coba lagi nanti';

  @override
  String get creator_social_links_save_failed =>
      'Gagal menyimpan tautan sosial. Silakan coba lagi nanti';

  @override
  String get creator_social_links_open_failed =>
      'Tidak dapat membuka tautan ini';

  @override
  String get chat_regenerate_bottom_tip =>
      '“Buat ulang” sekarang ada di sini! Gunakan tombol ini jika ingin jawaban yang berbeda.';

  @override
  String get chat_continue_bottom_tip =>
      '“Lanjutkan” sekarang ada di sini! Gunakan tombol ini jika ingin karakter melanjutkan bicara.';

  @override
  String get languageSelectionSubtitle =>
      'Pilih bahasa yang paling nyaman Anda gunakan';

  @override
  String get chatStatusBarTitle => 'Status';

  @override
  String get chatStatusBarSubtitle =>
      'Pilih informasi yang ingin ditampilkan di chat';

  @override
  String get chatStatusMood => 'Suasana hati';

  @override
  String get chatStatusOutfit => 'Pakaian';

  @override
  String get chatStatusRelationship => 'Hubungan';

  @override
  String get chatStatusThought => 'Pikiran';

  @override
  String get chatStatusWeather => 'Cuaca';

  @override
  String get chatStatusCurrentState => 'Kondisi saat ini';

  @override
  String get chatStatusAction => 'Tindakan';

  @override
  String get chatStatusAffinity => 'Kedekatan';

  @override
  String get chatPreferenceTitle => 'Preferensi Chat';

  @override
  String get chatPreferenceSubtitle =>
      'Pengaturan ini hanya berlaku untuk chat saat ini dan tetap aktif sampai kamu mengubah atau menghapusnya.';

  @override
  String get chatPreferenceHint =>
      'Contoh:\\nJangan panggil aku sayang\\nBuat balasan lebih singkat\\nJangan sering menambahkan tindakan atau ekspresiku';

  @override
  String get chatPreferenceClear => 'Hapus';

  @override
  String get chatSettingsDone => 'Selesai';

  @override
  String get chat_mode_resonance => 'Resonansi';

  @override
  String get chat_mode_gemini_cost =>
      '10 kali pertama per hari gratis, lalu 1 poin';

  @override
  String get chat_mode_gemini_desc =>
      'Cocok untuk obrolan santai dan pendampingan sehari-hari.';

  @override
  String get chat_mode_story_cost => '5 poin';

  @override
  String get chat_mode_immersive_cost => '7 poin';

  @override
  String get chat_mode_resonance_cost => '10 poin';

  @override
  String get chat_mode_resonance_desc =>
      'Mengembangkan emosi, ketegangan hubungan, dan reaksi karakter dengan lebih halus.';

  @override
  String get chat_mode_gemini_cost_short => '1 Bunga';

  @override
  String get chat_mode_story_cost_short => '5 Bunga';

  @override
  String get chat_mode_immersive_cost_short => '7 Bunga';

  @override
  String get chat_mode_resonance_cost_short => '10 Bunga';

  @override
  String get notification_channel_chat_description =>
      'Digunakan untuk menerima balasan terbaru dari karakter dan pengingat game.';

  @override
  String get subscription_star_contract_name =>
      'Lianlian Shiguang · Perjanjian Bintang';

  @override
  String moment_notification_comment_on_your_post(
      Object commentText, Object senderNickname) {
    return '$senderNickname berkomentar di postinganmu: “$commentText”';
  }

  @override
  String get moment_notification_new_reply_title =>
      'Ada balasan baru di postinganmu! 💬';

  @override
  String get moment_notification_character_popularity_title =>
      'Popularitas karakter sedang melejit! 🔥';

  @override
  String get font_size_small => 'Kecil';

  @override
  String get font_size_standard => 'Standar';

  @override
  String get font_size_slightly_large => 'Agak Besar';

  @override
  String get font_size_large => 'Besar';

  @override
  String get font_size_extra_large => 'Sangat Besar';

  @override
  String get font_selection_title => 'Font';

  @override
  String get font_selection_description =>
      'Pilih font yang paling nyaman untuk membaca cerita dan mengobrol.';

  @override
  String get font_size_title => 'Ukuran Font';

  @override
  String get font_selection_tagline =>
      'Tuliskan kembali kisahmu bersama dia yang kamu sukai.';

  @override
  String font_selection_applied_message(Object value1) {
    return '“$value1” telah diterapkan';
  }

  @override
  String get font_selection_local_storage_note =>
      'Font dan ukuran akan langsung diterapkan dan disimpan di perangkat ini. Saat tampilan default dipulihkan, pengaturan akan kembali ke “Shiguang Serif + Standar”.';

  @override
  String get inbox_customer_service_report => 'Laporan Layanan Pelanggan';

  @override
  String get inbox_content_text_message_player_title_send =>
      'Judul yang dikirim pemain';

  @override
  String get inbox_content_text_message_player_content_send =>
      'Isi yang dikirim pemain';

  @override
  String avatar_frame_equipped_message(Object value1) {
    return '“$value1” telah dipasang';
  }

  @override
  String get avatar_frame_unequip_frame_snackbar => 'Bingkai avatar dilepas';

  @override
  String get avatar_frame_unequip_frame_message_event => 'Bingkai Avatar Event';

  @override
  String get avatar_frame_message => 'Bingkai Avatar';

  @override
  String avatar_frame_load_failed(Object value1) {
    return 'Gagal memuat bingkai avatar: $value1';
  }

  @override
  String get avatar_frame_parse_frames_message_select =>
      'Pilih bingkai avatar yang ingin digunakan';

  @override
  String get avatar_frame_parse_frames_message_event =>
      'Bingkai avatar dari event akan tersimpan permanen setelah diperoleh dan dapat diganti atau dilepas kapan saja.';

  @override
  String get avatar_frame_parse_frames_title => 'Jangan gunakan bingkai avatar';

  @override
  String get avatar_frame_parse_frames_subtitle_avatar =>
      'Tampilkan avatar asli';

  @override
  String get avatar_frame_parse_frames_message_event_shop_redeem_current =>
      'Kamu belum memiliki bingkai avatar.\nBingkai yang ditukar di toko event akan muncul di sini.';

  @override
  String get avatar_frame_parse_frames_message_event_variant_b =>
      'Bingkai Avatar Terbatas Event';

  @override
  String get background_settings_message => 'Latar Terbatas';

  @override
  String get background_title_exclusive_photo_current =>
      'Belum ada foto eksklusif';

  @override
  String get background_subtitle_unlock_character_photo =>
      'Foto karakter yang dibuka nanti akan muncul di sini.';

  @override
  String get background_title_login => 'Masuk untuk melihat latar terbatas';

  @override
  String get background_subtitle_redeem_chat_event =>
      'Latar chat yang diperoleh dari event akan disimpan di sini.';

  @override
  String get background_title => 'Kamu belum mendapatkan latar terbatas';

  @override
  String get background_subtitle_event_shop_redeem_chat =>
      'Latar chat yang ditukar di toko event akan muncul di sini.';

  @override
  String get background_is_limited_background_type_message_chat_event =>
      'Latar Chat Terbatas Event';

  @override
  String background_is_limited_background_type_message_current_chat(
      Object value1) {
    return 'Jadikan “$value1” sebagai latar chat saat ini?';
  }

  @override
  String character_edit_message_character_settings(Object value1) {
    return '[Kepribadian dan pengaturan karakter]\n$value1';
  }

  @override
  String character_edit_message(Object value1) {
    return '[Nada dan gaya bicara]\n$value1';
  }

  @override
  String character_edit_message_variant_b(Object value1) {
    return '[Interaksi sosial dan lingkungan]\n$value1';
  }

  @override
  String character_edit_save_to_draft_message_current_character(Object value1) {
    return 'Karakter utama saat ini: 【$value1】\n';
  }

  @override
  String character_edit_message_back(Object result) {
    return '🚪 Kembali ke ProfilePage awal: $result';
  }

  @override
  String character_edit_save_character_message(Object value1) {
    return '📦 Bersiap memindahkan $value1 fragmen ingatan:';
  }

  @override
  String character_edit_message_complete(Object value1) {
    return '✅ Berhasil memindahkan $value1 fragmen ingatan';
  }

  @override
  String character_edit_preload_first_voice_sample_message_background_start(
      Object voiceId) {
    return '⏳ Memulai pemuatan awal Voice pertama di latar belakang: $voiceId';
  }

  @override
  String get character_edit_preload_first_voice_sample_message_update =>
      '⚠️ Daftar Voice diperbarui; hasil pemuatan awal lama dilewati';

  @override
  String
      get character_edit_preload_first_voice_sample_message_background_complete =>
          '✅ Pemuatan awal Voice pertama di latar belakang selesai';

  @override
  String get character_edit_preload_first_voice_sample_message_failed =>
      '⚠️ Gagal memuat awal Voice pertama:';

  @override
  String character_edit_preload_first_voice_sample_message(Object value1) {
    return '✅ matchVoiceFromBank mengembalikan: $value1';
  }

  @override
  String get character_edit_error_voice =>
      'Format respons layanan suara tidak valid';

  @override
  String get character_edit_error_voice_variant_b =>
      'Layanan suara tidak mengembalikan previews';

  @override
  String character_edit_message_success_voice_match(Object value1) {
    return '✅ Berhasil mencocokkan $value1 suara Voice Bank';
  }

  @override
  String get character_edit_message_failed_match =>
      '========== Pencocokan Voice Bank gagal ==========';

  @override
  String get character_edit_message_error_match =>
      '========== Kesalahan pencocokan Voice Bank tidak diketahui ==========';

  @override
  String get character_edit_preview_voice_sample_error_preview =>
      'Format respons layanan pratinjau tidak valid';

  @override
  String get character_edit_preview_voice_sample_error_preview_variant_b =>
      'Data audio pratinjau kosong';

  @override
  String get character_edit_preview_voice_sample_error_failed_preview =>
      'Gagal mengurai audio pratinjau';

  @override
  String get character_edit_test_voice_settings_message_failed =>
      '========== testVoiceSettings gagal ==========';

  @override
  String character_edit_confirm_voice_selection_message_selected(
      Object realVoiceId) {
    return '✅ Voice ID aktual dipilih: $realVoiceId';
  }

  @override
  String
      get character_edit_confirm_voice_selection_message_save_failed_select =>
          '========== Gagal menyimpan pilihan Voice Bank ==========';

  @override
  String
      get character_edit_confirm_voice_selection_message_failed_voice_selected =>
          '========== Gagal memilih suara Voice Bank ==========';

  @override
  String get character_to_map_message_creator => 'Kreator Misterius';

  @override
  String get character_get_character_by_id_message_load_background_story =>
      'Memuat latar belakang cerita...';

  @override
  String get character_get_character_by_id_message_sync =>
      'Menyinkronkan cerita awal...';

  @override
  String get character_get_character_by_id_message =>
      'Menyiapkan kalimat pembuka...';

  @override
  String get character_get_character_by_id_message_background =>
      'Memuat latar...';

  @override
  String get character_get_character_by_id_message_load =>
      'Memuat dunia cerita...';

  @override
  String get character_get_character_by_id_message_load_settings =>
      'Memuat pengaturan inti karakter...';

  @override
  String get character_get_character_by_id_message_variant_b =>
      'Memuat kepribadian...';

  @override
  String get character_get_character_by_id_message_appearance =>
      'Memuat deskripsi penampilan...';

  @override
  String get character_get_character_by_id_message_variant_c =>
      'Memuat gaya bicara...';

  @override
  String get character_get_character_by_id_message_load_variant_b =>
      'Belum dimuat';

  @override
  String get character_get_character_by_id_message_variant_d => 'Orang asing';

  @override
  String get character_get_character_by_id_message_load_variant_c =>
      'Memuat contoh dialog...';

  @override
  String get character_get_character_by_id_message_variant_e =>
      'Pertemuan Pertama';

  @override
  String get character_get_character_by_id_message_variant_f => 'Sudah Kenal';

  @override
  String get character_get_character_by_id_message_variant_g => 'PDKT';

  @override
  String get chat_input_message_sticker => 'Stiker';

  @override
  String get chat_text => 'Batas chat santai gratis hari ini telah tercapai';

  @override
  String get chat_message_flowers_today_continue =>
      'Kamu sudah menggunakan 10 chat santai gratis hari ini.\n\nSelanjutnya, setiap chat santai membutuhkan 1 Bunga. Lanjutkan?';

  @override
  String get chat_text_continue => 'Setuju dan Lanjutkan';

  @override
  String get chat_empty_message_label_current_sticker =>
      'Saat ini belum ada stiker yang dapat digunakan.';

  @override
  String get chat_empty_message_label_sticker =>
      'Belum ada stiker yang baru digunakan';

  @override
  String get chat_empty_message_label_sticker_variant_b =>
      'Belum ada stiker favorit';

  @override
  String get chat_empty_message_label_current_sticker_variant_b =>
      'Saat ini belum ada stiker yang dapat digunakan';

  @override
  String get chat_empty_message_sticker => 'Stiker Saya';

  @override
  String get chat_empty_message => 'Baru Digunakan';

  @override
  String get chat_empty_message_variant_b => 'Favorit';

  @override
  String get chat_send_sticker_message_current_unavailable_sticker =>
      'Stiker ini sedang tidak dapat digunakan';

  @override
  String chat_message_theater(Object sceneTitle) {
    return '—— Teater・$sceneTitle ——';
  }

  @override
  String get chat_handle_regenerate_button_message_character_reply_again =>
      'Balasan terakhir karakter akan dibuat ulang.';

  @override
  String creator_profile_reason_tile_message_report_select_reason(
      Object creatorName) {
    return 'Pilih alasan untuk melaporkan “$creatorName”:';
  }

  @override
  String get widget_key_message => 'Status';

  @override
  String get widget_key_message_variant_b => 'Lokasi';

  @override
  String get widget_label_character => 'Belum ada status karakter';

  @override
  String get widget_format_post_time_label_moment_latest => 'Postingan Terbaru';

  @override
  String get widget_format_post_time_label_update_moment =>
      'Baru saja memperbarui postingan';

  @override
  String widget_format_post_time_label_minutes_ago_update_moment(
      Object value1) {
    return 'Memperbarui postingan $value1 menit lalu';
  }

  @override
  String widget_format_post_time_label_hours_ago_update_moment(Object value1) {
    return 'Memperbarui postingan $value1 jam lalu';
  }

  @override
  String get widget_format_post_time_label_update_moment_days =>
      'Memperbarui postingan kemarin';

  @override
  String widget_format_post_time_label_update_moment_days_ago(Object value1) {
    return 'Memperbarui postingan $value1 hari lalu';
  }

  @override
  String widget_format_post_time_label_update_moment_variant_b(
      Object value1, Object value2) {
    return 'Memperbarui postingan pada $value1/$value2';
  }

  @override
  String get widget_format_post_time_message_share_photo =>
      'Membagikan sebuah foto';

  @override
  String get widget_format_post_time_message_update_moment =>
      'Memperbarui postingan';

  @override
  String get widget_format_post_time_message_current_character_moment =>
      'Belum ada postingan karakter';

  @override
  String get widget_extract_daily_quote_message => 'Lokasi:';

  @override
  String get widget_format_daily_quote_time_message_today =>
      'Belum ada satu kalimat untuk hari ini';

  @override
  String get widget_load_period_care_state_message_today =>
      '“Jangan terlalu memaksakan diri hari ini. Aku akan menemanimu pelan-pelan.”';

  @override
  String widget_load_period_care_state_message_period_days(Object dayCount) {
    return 'Hari ke-$dayCount menstruasi';
  }

  @override
  String get widget_load_period_care_state_message_days =>
      '“Beberapa hari ini coba istirahat lebih awal. Jangan terlalu memforsir diri.”';

  @override
  String get widget_load_period_care_state_message_today_start =>
      'Diperkirakan mulai hari ini';

  @override
  String widget_load_period_care_state_message_days_variant_b(
      Object daysUntil) {
    return 'Diperkirakan $daysUntil hari lagi';
  }

  @override
  String get widget_load_period_care_state_message_today_variant_b =>
      '“Kamu sudah berusaha keras. Jaga dirimu baik-baik hari ini.”';

  @override
  String get widget_load_period_care_state_message_period_end =>
      'Menstruasi baru saja selesai';

  @override
  String get widget_load_period_care_state_message_today_variant_c =>
      '“Jangan lupa jaga dirimu baik-baik hari ini juga.”';

  @override
  String get widget_load_period_care_state_message_current_reminder =>
      'Saat ini tidak ada pengingat siklus khusus';

  @override
  String get widget_load_period_care_state_message =>
      'Catatan siklus belum cukup';

  @override
  String get widget_parse_character_birthday_message => 'Tahun';

  @override
  String get widget_parse_character_birthday_message_variant_b => 'Bulan';

  @override
  String get widget_build_birthday_countdown_lines_message_character_birthday =>
      'Ulang Tahun Karakter';

  @override
  String get widget_build_birthday_countdown_lines_message_birthday_settings =>
      'Ulang tahun belum diatur';

  @override
  String widget_build_birthday_countdown_lines_message_birthday_countdown(
      Object birthdayLabel) {
    return 'Menuju ulang tahunnya・$birthdayLabel';
  }

  @override
  String get widget_build_birthday_countdown_lines_message_today => 'Hari ini';

  @override
  String widget_build_birthday_countdown_lines_message_days(Object days) {
    return '$days hari lagi';
  }

  @override
  String get widget_build_birthday_countdown_lines_message =>
      'Sejak bertemu dengannya';

  @override
  String get widget_build_birthday_countdown_lines_message_variant_b =>
      'Belum ada catatan pertemuan';

  @override
  String widget_build_birthday_countdown_lines_message_days_variant_b(
      Object value1) {
    return '$value1 hari';
  }

  @override
  String get widget_build_birthday_countdown_lines_message_variant_c =>
      'Hari Penting';

  @override
  String get widget_build_birthday_countdown_lines_message_date_select =>
      'Belum memilih tanggal';

  @override
  String widget_build_birthday_countdown_lines_message_elapsed_days(
      Object value1) {
    return 'Sudah lewat $value1 hari';
  }

  @override
  String get widget_settings_remove_title_character_latest =>
      'Postingan Terbaru Karakter';

  @override
  String get widget_settings_remove_subtitle_moment_latest =>
      'Lihat kabar terbarunya tanpa membuka app.';

  @override
  String get widget_settings_remove_title_period => 'Pendampingan Menstruasi';

  @override
  String get widget_settings_remove_subtitle_character_end =>
      'Sedikit lebih banyak perhatian dari karakter sebelum, selama, dan setelah menstruasi.';

  @override
  String get widget_settings_remove_title => 'Kalimat Hari Ini';

  @override
  String get widget_settings_remove_subtitle_days =>
      'Setiap hari, satu kalimat akan menunggumu di layar utama.';

  @override
  String get widget_settings_remove_title_reminder => 'Hari Jadi / Pengingat';

  @override
  String get widget_settings_remove_subtitle_character_birthday_reminder =>
      'Ingat bersama hari pertama bertemu dan ulang tahun, serta biarkan karakter mengingatkanmu tentang hal-hal penting.';

  @override
  String get widget_settings_remove_title_character => 'Status Karakter';

  @override
  String get widget_settings_remove_subtitle_chat_latest_mood =>
      'Tampilkan suasana hati, status, dan lokasi terbaru dari chat di layar utama.';

  @override
  String get widget_settings_size_label => 'Sedang';

  @override
  String get widget_settings_size_label_message_send =>
      'Permintaan untuk menambahkan ke layar utama telah dikirim.';

  @override
  String get widget_settings_size_label_message_try_again_later_failed =>
      'Gagal menambahkan ke layar utama. Coba lagi nanti.';

  @override
  String get widget_settings_edit_saved_widget_message_character_reminder_again =>
      '“Pengingat Tugas Karakter” versi lama telah digabungkan ke “Hari Jadi / Pengingat”. Silakan buat ulang.';

  @override
  String get widget_settings_delete_saved_widget_title_delete_small =>
      'Hapus widget?';

  @override
  String
      widget_settings_delete_saved_widget_message_stop_display_long_press_home_after_delete(
          Object value1, Object value2) {
    return 'Hapus “$value1・$value2”?\n\nSetelah dihapus, widget ini akan berhenti menampilkan konten karakter dan akan meminta pemain menekan lama layar utama untuk menghapusnya.';
  }

  @override
  String get widget_settings_delete_saved_widget_message_delete_settings_small =>
      'Pengaturan widget telah dihapus; widget terkait di layar utama telah dinonaktifkan.';

  @override
  String get widget_settings_message_desktop_widget => 'Widget Layar Utama';

  @override
  String get widget_settings_message_character_days =>
      'Biarkan karakter favoritmu menemanimu setiap hari.';

  @override
  String get widget_settings_message_small => 'Widget Saya';

  @override
  String get widget_settings_message_desktop_widget_variant_b =>
      'Belum ada widget layar utama';

  @override
  String get widget_settings_message_character_reminder =>
      'Pilih karakter favorit dan tampilkan pengingat, postingan, atau statusnya di layar utama.';

  @override
  String widget_settings_message_size(Object value1) {
    return 'Ukuran $value1';
  }

  @override
  String get widget_settings_tooltip => 'Tambahkan ke Layar Utama';

  @override
  String get widget_settings_tooltip_small => 'Edit Widget';

  @override
  String get widget_settings_tooltip_delete_small => 'Hapus Widget';

  @override
  String get widget_settings_message_desktop_widget_variant_c =>
      'Tambah Widget Layar Utama';

  @override
  String get widget_settings_message_character_photo_content_select_small =>
      'Setiap widget dapat memilih karakter, foto karakter, dan konten tampilan secara terpisah. Kamu juga dapat menempatkan beberapa karakter sekaligus di layar utama.';

  @override
  String get widget_settings_desktop_type_selection_message_select_small =>
      'Pilih Widget';

  @override
  String get widget_settings_desktop_type_selection_message_select =>
      'Pilih dulu cara karakter ingin menemanimu di layar utama.';

  @override
  String
      get widget_settings_go_to_photo_step_message_try_again_later_failed_load_character_photo =>
          'Gagal memuat foto karakter. Coba lagi nanti.';

  @override
  String get widget_settings_message_character_select => 'Pilih Karakter';

  @override
  String get widget_settings_message_character_friend_days =>
      'Hanya karakter yang sudah kamu tambahkan sebagai teman atau pernah diajak mengobrol yang akan ditampilkan.';

  @override
  String get widget_settings_hint_character_search => 'Cari Karakter';

  @override
  String get widget_settings_message_try_again_later_failed_load_character =>
      'Gagal memuat karakter. Coba lagi nanti.';

  @override
  String get widget_settings_message_current_character_chat_friend_add =>
      'Saat ini tidak ada karakter yang sesuai. Coba ngobrol dengan karakter terlebih dahulu atau tambahkan sebagai teman.';

  @override
  String get widget_settings_message_character_photo_select =>
      'Berikutnya・Pilih Foto Karakter';

  @override
  String
      get widget_settings_desktop_photo_selection_message_character_photo_select =>
          'Pilih Foto Karakter';

  @override
  String
      widget_settings_desktop_photo_selection_message_current_affection_unlocked_photo(
          Object value1) {
    return 'Afeksi saat ini $value1・Foto yang sudah terbuka dapat langsung digunakan.';
  }

  @override
  String
      get widget_settings_desktop_photo_selection_message_current_character_photo =>
          'Karakter ini saat ini tidak memiliki foto yang dapat digunakan.';

  @override
  String
      widget_settings_desktop_photo_selection_message_required_affection_unlock_photo(
          Object value1) {
    return 'Diperlukan afeksi $value1 untuk membuka foto ini.';
  }

  @override
  String get widget_settings_message_photo_public => 'Foto Publik';

  @override
  String widget_settings_message_unlock(Object value1) {
    return 'Terbuka pada Afeksi $value1';
  }

  @override
  String widget_settings_message_unlocked(Object value1) {
    return 'Sudah Terbuka・Afeksi $value1';
  }

  @override
  String get widget_settings_message_content_settings =>
      'Berikutnya・Atur Konten Tampilan';

  @override
  String get widget_settings_open_preview_message_player_select =>
      'Pilih dulu event / tugas yang dibuat pemain.';

  @override
  String get widget_settings_pick_custom_memo_event_message_login_account =>
      'Silakan masuk terlebih dahulu.';

  @override
  String
      get widget_settings_pick_custom_memo_event_message_memo_current_character =>
          'Karakter ini belum memiliki event / memo.';

  @override
  String get widget_settings_pick_custom_memo_event_message_player_select =>
      'Pilih event buatan pemain';

  @override
  String get widget_settings_message_try_again_later_failed_load =>
      'Gagal memuat event. Coba lagi nanti.';

  @override
  String get widget_settings_message_content_settings_variant_b =>
      'Atur Konten Tampilan';

  @override
  String get widget_settings_subtitle_content =>
      'Sesuaikan konten yang ingin kamu lihat di layar utama.';

  @override
  String get widget_settings_message_small_variant_b =>
      'Berikutnya・Pratinjau Widget';

  @override
  String get widget_settings_title => 'Tampilan Postingan';

  @override
  String get widget_settings_title_variant_b => 'Tampilkan Gambar Postingan';

  @override
  String get widget_settings_title_variant_c => 'Tampilkan Jumlah Suka';

  @override
  String get widget_settings_title_comment => 'Tampilkan Jumlah Komentar';

  @override
  String get widget_settings_title_variant_d => 'Privasi & Pendampingan';

  @override
  String get widget_settings_title_variant_e => 'Mode Privasi';

  @override
  String get widget_settings_subtitle_period_character =>
      'Di layar utama hanya tampilkan perhatian karakter tanpa menampilkan informasi menstruasi secara langsung.';

  @override
  String get widget_settings_title_variant_f => 'Mode Rinci';

  @override
  String get widget_settings_subtitle_end =>
      'Dapat menampilkan status siklus seperti akan dimulai, sedang berlangsung, atau baru selesai.';

  @override
  String get widget_settings_title_variant_g => 'Tampilkan Status Siklus';

  @override
  String get widget_settings_title_time => 'Tampilkan Waktu';

  @override
  String get widget_settings_title_update => 'Cara Pembaruan';

  @override
  String get widget_settings_message_update_days => 'Perbarui sekali sehari';

  @override
  String get widget_settings_message_update =>
      'Perbarui setiap kali app dibuka';

  @override
  String get widget_settings_text_update => 'Perbarui setelah membuka app';

  @override
  String get widget_settings_title_content => 'Konten Hari Jadi';

  @override
  String get widget_settings_title_days => 'Hari Sejak Bertemu';

  @override
  String get widget_settings_subtitle_character_today_days =>
      'Tampilkan jumlah hari sejak kamu dan karakter pertama kali bertemu hingga hari ini.';

  @override
  String get widget_settings_subtitle_character_birthday =>
      'Tampilkan berapa lama lagi menuju ulang tahun karakter.';

  @override
  String get widget_settings_title_player => 'Event / Tugas Buatan Pemain';

  @override
  String get widget_settings_message_memo_character_select_reminder =>
      'Pilih event atau tugas dari memo / pengingat karakter ini.';

  @override
  String widget_settings_message_selected(Object _selectedMemoContent) {
    return 'Dipilih: $_selectedMemoContent';
  }

  @override
  String get widget_settings_message_select => 'Pilih maksimal 3 item';

  @override
  String get widget_settings_message_character =>
      'Status karakter dapat menampilkan maksimal 3 item.';

  @override
  String get widget_settings_message_small_variant_c => 'Pratinjau Widget';

  @override
  String get widget_settings_title_confirm => 'Konfirmasi Akhir';

  @override
  String get widget_settings_subtitle_large =>
      'Lihat dulu kira-kira seperti apa tampilannya di layar utama.';

  @override
  String get widget_settings_title_size => 'Ukuran';

  @override
  String get widget_settings_title_variant_h => 'Tata Letak';

  @override
  String get widget_settings_label_photo => 'Foto Layar Penuh';

  @override
  String get widget_settings_label_character => 'Kartu Karakter';

  @override
  String get widget_settings_message_sync => 'Menyinkronkan…';

  @override
  String get widget_settings_message_desktop_widget_add =>
      'Tambah Widget Layar Utama';

  @override
  String get widget_settings_sample_lines_message_today_end =>
      '“Hari ini selesai sedikit lebih cepat dari perkiraan.”';

  @override
  String get widget_settings_sample_lines_message_days =>
      '“Beberapa hari ini jangan terlalu memaksakan diri.”';

  @override
  String get widget_settings_sample_lines_message_period => 'Sedang menstruasi';

  @override
  String get widget_settings_sample_lines_message_today =>
      '“Hari ini istirahatlah sedikit lebih banyak.”';

  @override
  String get widget_settings_sample_lines_message_today_variant_b =>
      '“Hari ini juga jangan lupa makan dengan baik.”';

  @override
  String get widget_settings_sample_lines_label_birthday_countdown =>
      'Menuju ulang tahunnya';

  @override
  String get widget_settings_sample_lines_label_days => '12 hari lagi';

  @override
  String get widget_settings_sample_lines_label_days_variant_b => '128 hari';

  @override
  String get widget_settings_sample_lines_message_mood =>
      'Suasana Hati｜Sedikit lelah';

  @override
  String get widget_settings_sample_lines_message_end =>
      'Status｜Baru selesai bekerja';

  @override
  String get widget_settings_sample_lines_message => 'Lokasi｜Di bawah kantor';

  @override
  String get widget_settings_sample_lines_message_variant_b =>
      'Hubungan｜Kekasih';

  @override
  String get widget_settings_sample_lines_message_variant_c =>
      'Pakaian｜Sweater rajut abu-abu muda';

  @override
  String get widget_settings_sample_lines_message_days_variant_b =>
      'Cuaca｜Agak sejuk';

  @override
  String get widget_settings_sample_lines_message_variant_d =>
      'Pikiran｜Ingin bertemu lebih cepat';

  @override
  String get widget_settings_sample_lines_message_variant_e =>
      'Aksi｜Sedang merapikan meja';

  @override
  String get widget_settings_sample_lines_message_affection =>
      'Afeksi｜Tenang dan dekat';

  @override
  String get edit_profile_message => 'Dekorasi Profil';

  @override
  String get edit_profile_message_current => 'Saat ini tidak digunakan';

  @override
  String
      get event_memory_character_load_characters_message_login_character_select =>
          'Silakan masuk sebelum memilih karakter';

  @override
  String get event_memory_character_center_message_memory_select =>
      'Pilih dengan siapa kamu ingin menyimpan kenangan ini';

  @override
  String get event_memory_character_center_message_character_friend_add =>
      'Hanya karakter yang kamu buat sendiri dan karakter yang sudah ditambahkan sebagai teman yang akan muncul di sini.';

  @override
  String get event_memory_character_center_message_current_character_select =>
      'Saat ini tidak ada karakter yang bisa dipilih';

  @override
  String get event_memory_character_center_message_public_character_character_friend_add =>
      'Buat karaktermu sendiri atau tambahkan dulu karakter publik yang kamu suka sebagai teman.';

  @override
  String get event_memory_character_message_character_select =>
      'Pilih karakter terlebih dahulu';

  @override
  String event_memory_character_message_continue(Object value1) {
    return 'Lanjutkan dengan $value1';
  }

  @override
  String get event_memory_character_card_message_private => 'Milikku・Privat';

  @override
  String get event_memory_character_error_label_load_again => 'Muat Ulang';

  @override
  String
      get event_memory_collection_show_collection_intro_if_needed_message_collection =>
          'Koleksi Shiguang';

  @override
  String get event_memory_collection_show_collection_intro_if_needed_message_collection_content =>
      'Ini adalah daftar koleksimu, tempat kamu dapat melihat semua yang telah disimpan.';

  @override
  String get event_memory_collection_text_collection_login =>
      'Silakan masuk untuk melihat koleksi';

  @override
  String get event_memory_collection_message_memory => 'Kenangan';

  @override
  String get event_memory_collection_message_chat_background => 'Latar Chat';

  @override
  String get event_memory_collection_message_avatar_frame_collection =>
      'Belum ada bingkai avatar yang dikoleksi';

  @override
  String get event_memory_collection_message_avatar_frame =>
      'Bingkai avatar terbatas yang kamu peroleh nanti akan muncul di sini.';

  @override
  String get event_memory_collection_message_collection_sticker =>
      'Belum ada stiker yang dikoleksi';

  @override
  String get event_memory_collection_message_sticker =>
      'Stiker yang kamu kumpulkan nanti akan disimpan di sini.';

  @override
  String get event_memory_collection_message_collection_chat_background =>
      'Belum ada latar chat yang dikoleksi';

  @override
  String get event_memory_collection_message_chat_background_variant_b =>
      'Latar chat terbatas yang kamu peroleh nanti akan muncul di sini.';

  @override
  String get event_memory_collection_tab_title_collection_temporary =>
      'Koleksi sementara tidak dapat dimuat';

  @override
  String get event_memory_collection_tab_title_collection_memory =>
      'Belum ada kenangan yang dikoleksi';

  @override
  String get event_memory_collection_tab_subtitle_limited_memory_complete =>
      'Setelah menyelesaikan kenangan terbatas, kamu dapat menyimpan momen favorit di sini.';

  @override
  String get event_memory_collection_item_card_label => 'Item Terbatas';

  @override
  String get event_memory_collection_confirm_delete_owned_item_message_delete =>
      'Hapus item terbatas?';

  @override
  String
      event_memory_collection_confirm_delete_owned_item_message_after_delete_unavailable(
          Object _itemTypeLabel) {
    return 'Setelah dihapus, kamu tidak akan dapat lagi menggunakan $_itemTypeLabel ini,';
  }

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_collection =>
          'dan item ini juga tidak akan muncul lagi di “Koleksi Shiguang”.\n\n';

  @override
  String get event_memory_collection_confirm_delete_owned_item_message_unavailable =>
      'Artinya kamu akan melepaskan item terbatas yang diperoleh kali ini, dan tindakan ini tidak dapat dibatalkan.\n\n';

  @override
  String
      event_memory_collection_confirm_delete_owned_item_message_delete_variant_b(
          Object value1) {
    return 'Yakin ingin menghapus “$value1”?';
  }

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_delete_variant_c =>
          'Item terbatas dihapus';

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_not_found_delete =>
          'Item terbatas ini tidak ditemukan dan mungkin sudah dihapus';

  @override
  String
      get event_memory_collection_confirm_delete_owned_item_message_collection_current_delete =>
          'Koleksi ini saat ini tidak dapat dihapus';

  @override
  String get event_memory_collection_show_preview_message =>
      'Menyiapkan gambar';

  @override
  String get event_memory_collection_show_preview_message_failed_load =>
      'Gagal memuat gambar';

  @override
  String get event_memory_collection_save_to_gallery_message_save_current =>
      'Versi web saat ini tidak mendukung penyimpanan langsung ke galeri ponsel';

  @override
  String get event_memory_collection_save_to_gallery_message_save_memory =>
      'Izin galeri diperlukan untuk menyimpan kenangan ini';

  @override
  String get event_memory_collection_save_to_gallery_message_memory =>
      'Gambar kenangan belum siap. Coba lagi.';

  @override
  String get event_memory_collection_save_to_gallery_message_failed_memory =>
      'Gagal membuat gambar kenangan';

  @override
  String get event_memory_collection_save_to_gallery_message_save =>
      'Tersimpan ke galeri ponsel ♡';

  @override
  String
      get event_memory_collection_save_to_gallery_message_save_confirm_failed =>
          'Gagal menyimpan. Periksa izin galeri lalu coba lagi.';

  @override
  String
      get event_memory_collection_delete_collection_title_collection_cancel =>
          'Hapus dari koleksi?';

  @override
  String get event_memory_collection_delete_collection_message_collection_cancel_memory =>
      'Setelah dihapus dari koleksi, kenangan ini tidak akan lagi muncul di “Koleksi Shiguang”.\n\nYakin ingin menghapusnya dari koleksi?';

  @override
  String
      get event_memory_collection_delete_collection_message_try_again_later_collection_cancel_failed =>
          'Gagal menghapus dari koleksi. Coba lagi nanti.';

  @override
  String get event_memory_collection_message_collection_memory =>
      'Koleksi Kenangan';

  @override
  String get event_memory_collection_label_play => 'Putar Lagi';

  @override
  String get event_memory_collection_label_save => 'Menyimpan…';

  @override
  String get event_memory_collection_label_save_variant_b => 'Simpan ke Galeri';

  @override
  String get event_memory_collection_collected_card_message_limited_memory =>
      'Lianlian Shiguang・Kenangan Terbatas';

  @override
  String get event_memory_collection_create_state_message_end_story =>
      'Ada beberapa momen yang\ntidak hilang hanya karena ceritanya berakhir.';

  @override
  String get event_memory_collection_text_collection =>
      'Kenangan tersimpan ini tidak memiliki Scene yang dapat diputar ulang';

  @override
  String get event_memory_collection_message => 'Lewati';

  @override
  String get event_memory_collection_message_end => 'Ketuk untuk Selesai';

  @override
  String get event_memory_collection_message_continue => 'Ketuk untuk Lanjut';

  @override
  String get event_memory_collection_message_variant_b =>
      'Ketuk untuk Tampilkan Teks Lengkap';

  @override
  String get event_memory_collection_collected_label_collection =>
      'Baru Dikoleksi';

  @override
  String get event_memory_collection_collected_item_label_collection_date =>
      'Tanggal koleksi tidak tercatat';

  @override
  String event_memory_collection_collected_item_label_collection(
      Object day, Object month, Object value1) {
    return 'Dikoleksi pada $value1/$month/$day';
  }

  @override
  String get event_memory_text_not_found_event => 'Data event tidak ditemukan';

  @override
  String get event_memory_message_limited_memory_failed_load =>
      'Gagal memuat kenangan terbatas';

  @override
  String get event_memory_as_map_label_unlocked => 'Sudah Terbuka';

  @override
  String event_memory_as_map_label_unlock(Object currencyIcon,
      Object currencyName, Object currentValue, Object requiredValue) {
    return 'Kumpulkan $currencyIcon $requiredValue $currencyName untuk membuka ($currentValue / $requiredValue)';
  }

  @override
  String get event_memory_as_map_label_unlock_task_event_complete =>
      'Terbuka setelah menyelesaikan tugas event yang ditentukan';

  @override
  String get event_memory_as_map_label_redeem_unlock_event =>
      'Terbuka setelah menukar item event yang ditentukan';

  @override
  String get event_memory_as_map_label_unlock_variant_b => 'Belum Terbuka';

  @override
  String get event_memory_hero_message =>
      'Simpan satu momen yang hanya milik kalian berdua di musim ini.';

  @override
  String event_memory_hero_message_limited_memory(
      Object totalCount, Object unlockedCount) {
    return 'Kenangan Terbatas  $unlockedCount / $totalCount';
  }

  @override
  String get event_memory_status_label_unlocked =>
      'Sudah Terbuka・Belum Dilihat';

  @override
  String get event_memory_status_label => 'Sudah Dilihat';

  @override
  String get event_memory_status_label_collection => 'Sudah Dikoleksi';

  @override
  String get event_memory_footer_label_memory_start =>
      'Kamu dapat memulai kenangan ini';

  @override
  String get event_memory_footer_label => 'Kamu dapat menontonnya lagi';

  @override
  String get event_memory_footer_label_collection =>
      'Tersimpan di Koleksi Shiguang';

  @override
  String get event_memory_empty_message_limited_memory_event_public =>
      'Event ini belum memiliki kenangan terbatas yang dipublikasikan';

  @override
  String get event_memory_performance_finish_message_memory =>
      'Kenangan ini telah tersimpan.';

  @override
  String get event_memory_performance_finish_message_save_collection =>
      'Koleksi tetap tersimpan di dalam game. Izin galeri hanya akan diminta saat menyimpan ke ponsel.';

  @override
  String get event_memory_performance_finish_message => 'Memproses…';

  @override
  String get event_memory_performance_finish_message_collection_memory =>
      'Koleksi Kenangan Ini';

  @override
  String get event_memory_performance_confirm_uncollect_memory_message_collection_cancel_memory_again_remove =>
      'Setelah dibatalkan, kenangan ini akan dihapus dari “Koleksi Shiguang”. Kamu tetap dapat menontonnya lagi dan mengoleksinya kembali nanti.';

  @override
  String
      get event_memory_performance_uncollect_memory_message_collection_login =>
          'Silakan masuk sebelum mengelola koleksi';

  @override
  String
      get event_memory_performance_collect_memory_message_collection_login_memory =>
          'Silakan masuk sebelum mengoleksi kenangan ini';

  @override
  String
      get event_memory_performance_collect_memory_message_collection_memory =>
          'Kenangan telah dikoleksi ♡';

  @override
  String
      get event_memory_performance_collect_memory_message_try_again_later_collection_failed =>
          'Gagal mengoleksi. Coba lagi nanti.';

  @override
  String get event_memory_performance_text_panel_message_complete =>
      'Ketuk untuk Selesai';

  @override
  String get event_memory_performance_build_performance_message => 'Lewati';

  @override
  String get event_memory_performance_text_play =>
      'Tidak ada Scene yang dapat diputar';

  @override
  String get event_memory_profile_change_profile_message_profile =>
      'Ganti Profil Shiguang';

  @override
  String get event_memory_profile_message_profile_confirm =>
      'Konfirmasi Profil Shiguang';

  @override
  String get event_memory_profile_center_text_profile_not_found =>
      'Tidak ditemukan Profil Shiguang yang dapat digunakan';

  @override
  String get event_memory_profile_center_message_memory =>
      'Sebagai siapa kamu akan berada dalam kenangan ini?';

  @override
  String get event_memory_profile_center_message_profile_character_start =>
      'Profil Shiguang yang paling baru kamu gunakan dengan karakter ini telah dipilih terlebih dahulu. Kamu dapat menggantinya sebelum memulai.';

  @override
  String event_memory_profile_center_message(Object value1) {
    return 'Sebagai “$value1” dengan';
  }

  @override
  String event_memory_profile_center_message_memory_variant_b(Object value1) {
    return '“$value1” dalam kenangan ini';
  }

  @override
  String get event_memory_profile_center_label_memory_start => 'Mulai Kenangan';

  @override
  String get event_message_failed_load => 'Gagal memuat data event';

  @override
  String get event_message_not_found => 'Event tidak ditemukan';

  @override
  String get event_remaining_label => 'Event Sedang Berlangsung';

  @override
  String event_remaining_label_days(Object value1) {
    return 'Sisa $value1 hari';
  }

  @override
  String event_remaining_label_hours(Object value1) {
    return 'Sisa $value1 jam';
  }

  @override
  String get event_remaining_label_end => 'Segera Berakhir';

  @override
  String get event_balance_pill_tooltip_back => 'Kembali';

  @override
  String event_claim_task_message_claim_current(
      Object currency, Object reward, Object value1, Object value2) {
    return 'Telah menerima $value1 $reward $value2. Saat ini kamu memiliki $currency';
  }

  @override
  String get event_claim_task_message_reward_claim => 'Hadiah telah diterima';

  @override
  String get event_claim_task_message_claim_failed => 'Gagal menerima';

  @override
  String get event_claim_task_message_task_claim =>
      'Tugas ini sudah pernah diklaim';

  @override
  String get event_claim_task_message_incomplete_task => 'Tugas belum selesai';

  @override
  String get event_task_list_label_task_load => 'Memuat tugas…';

  @override
  String get event_task_list_label_task_current => 'Saat ini tidak ada tugas';

  @override
  String get event_task_list_label_task_login_progress =>
      'Masuk untuk melihat progres tugas event';

  @override
  String get event_milestone_progress_label_reward_load =>
      'Memuat hadiah akumulasi…';

  @override
  String get event_milestone_progress_label_reward_current =>
      'Saat ini tidak ada hadiah akumulasi';

  @override
  String event_build_with_total_message_current(Object totalEarned) {
    return 'Saat ini  $totalEarned';
  }

  @override
  String get event_progress_ref_message_redeem_confirm =>
      'Konfirmasi Penukaran';

  @override
  String event_progress_ref_message_redeem_flowers(
      Object itemName, Object price, Object rewardAmount, Object value1) {
    return 'Gunakan $value1 $price untuk menukar “$itemName”?\n\nSetelah ditukar, kamu akan menerima $rewardAmount Bunga.';
  }

  @override
  String event_progress_ref_message_redeem(
      Object itemName, Object price, Object value1) {
    return 'Gunakan $value1 $price untuk menukar “$itemName”?';
  }

  @override
  String event_progress_ref_message_redeem_success_flowers(
      Object returnedReward) {
    return 'Penukaran berhasil! Mendapat $returnedReward Bunga';
  }

  @override
  String event_progress_ref_message_event_collection_redeem_success_add(
      Object itemName) {
    return 'Penukaran berhasil! “$itemName” telah ditambahkan ke Koleksi Event';
  }

  @override
  String get event_progress_ref_message_redeem_failed => 'Penukaran gagal';

  @override
  String get event_progress_ref_message_redeem_variant_b =>
      'Item ini sudah pernah ditukar';

  @override
  String get event_progress_ref_message_insufficient => 'Mata uang tidak cukup';

  @override
  String event_progress_ref_message_insufficient_variant_b(Object value1) {
    return '$value1 tidak cukup';
  }

  @override
  String get event_progress_ref_message_redeem_variant_c => 'Tukar';

  @override
  String get event_progress_ref_message_redeem_variant_d => 'Sudah Ditukar';

  @override
  String event_message_redeem_flowers(Object rewardAmount) {
    return 'Setelah ditukar, kamu akan menerima $rewardAmount Bunga';
  }

  @override
  String event_message_redeem(Object redeemedCount) {
    return 'Sudah ditukar $redeemedCount kali';
  }

  @override
  String get event_message_event_shop_login =>
      'Masuk untuk menggunakan toko event';

  @override
  String get event_message_redeem_current =>
      'Saat ini tidak ada item yang dapat ditukar';

  @override
  String event_shop_item_card_message_flowers(Object rewardAmount) {
    return 'Dapatkan $rewardAmount Bunga';
  }

  @override
  String get event_message_insufficient => 'Tidak cukup';

  @override
  String get notification_message_player => 'Gambar lampiran pemain';

  @override
  String notification_message_qixi_letter(Object value1) {
    return 'Surat Qixi dari $value1';
  }

  @override
  String recommendation_remaining_label_days(Object value1) {
    return 'Sisa $value1 hari';
  }

  @override
  String recommendation_remaining_label_hours(Object value1) {
    return 'Sisa $value1 jam';
  }

  @override
  String get settings_subtitle_character_days =>
      'Biarkan karakter favoritmu menemanimu setiap hari';

  @override
  String moment_notification_comment_on_character_post(
      Object authorName, Object commentText, Object senderNickname) {
    return '$senderNickname meninggalkan komentar untuk $authorName: “$commentText”';
  }

  @override
  String get inbox_content_text_message_customer_service_message_send =>
      'Pesan dukungan pelanggan yang sudah dikirim';

  @override
  String get character_edit_relationship_none_label => 'Tidak ada';

  @override
  String get auth_cancel_account_deletion_failed =>
      'Gagal membatalkan penghapusan akun. Coba lagi nanti.';

  @override
  String get auth_delete_account_failed => 'Gagal menghapus akun';

  @override
  String get auth_request_account_deletion_failed =>
      'Gagal mengajukan penghapusan akun. Coba lagi nanti.';

  @override
  String get theme_font_shiguang_serif => 'Shiguang Serif';

  @override
  String get theme_font_clean_sans => 'Sans Bersih';

  @override
  String get theme_font_system => 'Font Sistem';

  @override
  String get theme_font_shiguang_serif_description =>
      'Lembut dan bernuansa sastra, cocok untuk membaca secara imersif';

  @override
  String get theme_font_clean_sans_description =>
      'Jelas dan rapi, nyaman untuk membaca dalam waktu lama';

  @override
  String get theme_font_system_description =>
      'Ikuti font sistem default perangkat';

  @override
  String get font_selection_serif_name => 'Noto Serif TC';

  @override
  String get font_selection_sans_name => 'Noto Sans TC';

  @override
  String get font_selection_system_name => 'Font sistem';

  @override
  String get font_selection_serif_description =>
      'Huruf serif elegan untuk pengalaman membaca yang mendalam.';

  @override
  String get font_selection_sans_description =>
      'Huruf sans-serif yang jelas dan lembut.';

  @override
  String get font_selection_system_description =>
      'Gunakan font bawaan perangkat.';

  @override
  String get font_selection_preview_sentence =>
      'Tulis bab baru kisahmu bersama orang yang kamu sukai.';

  @override
  String get avatar_frame_error_generic => 'Kesalahan';

  @override
  String get avatar_frame_sign_in_required => 'Silakan masuk terlebih dahulu';

  @override
  String get avatar_frame_default_name => 'Bingkai avatar acara';

  @override
  String get background_exclusive_photos_tab => 'Foto Eksklusif';

  @override
  String get background_world_sign_in_chat =>
      'Silakan masuk dan buka obrolan dunia';

  @override
  String get background_world_photo_load_error => 'Kesalahan';

  @override
  String get background_world_no_photos => 'Tidak ada foto dunia yang tersedia';

  @override
  String get background_world_cover => 'Sampul Dunia';

  @override
  String get background_world_cover_confirm =>
      'Gunakan sampul dunia sebagai latar obrolan ini?';

  @override
  String get background_world_default_limited => 'Latar Terbatas';

  @override
  String get background_world_default_character => 'Karakter';

  @override
  String get background_world_no_character_photos =>
      'Tidak ada foto karakter yang tersedia';

  @override
  String background_world_unlock_required(int count) {
    return 'Perlu $count poin afeksi untuk membuka';
  }

  @override
  String background_world_character_confirm(String name) {
    return 'Gunakan foto $name sebagai latar obrolan dunia?';
  }

  @override
  String background_world_affection_count(int count) {
    return '$count Afeksi';
  }

  @override
  String get reply_selection => 'Opsi balasan';

  @override
  String get chat_home_character_tab => 'Obrolan karakter';

  @override
  String get chat_home_world_tab => 'Dunia Terbuka';

  @override
  String get chat_home_world_error_generic => 'Kesalahan';

  @override
  String get chat_home_world_pinned => 'Obrolan dunia disematkan';

  @override
  String get chat_home_world_deleted =>
      'Obrolan dunia dan riwayat percakapan dihapus';

  @override
  String get chat_home_world_action_done => 'Selesai';

  @override
  String get chat_home_world_rename_title => 'Beri nama kenangan ini';

  @override
  String chat_home_world_delete_confirm(String name) {
    return 'Hapus riwayat obrolan “$name”?\n\nPercakapan, ringkasan cerita, hubungan, dan memo akan dihapus permanen dan tidak dapat dipulihkan. Dunia yang diterbitkan kreator tetap tersedia.';
  }

  @override
  String get chat_home_world_empty_title => 'Belum ada obrolan Dunia Terbuka';

  @override
  String get chat_home_world_empty_desc =>
      'Mulai bermain di Dunia Terbuka agar obrolan muncul di sini.';

  @override
  String get chat_home_world_unnamed => 'Dunia tanpa nama';

  @override
  String get chat_home_world_private_test => 'Uji coba privat';

  @override
  String get chat_home_world_no_messages => 'Belum ada pesan';

  @override
  String get expand_features => 'Tampilkan fitur lainnya';

  @override
  String get chat_sticker_all => 'Semua';

  @override
  String get chat_mode_short_daily => 'Harian';

  @override
  String get chat_mode_short_story => 'Cerita';

  @override
  String get chat_mode_short_immersive => 'Imersif';

  @override
  String get chat_mode_short_resonance => 'Resonansi';

  @override
  String get chat_mode_short_gemini => 'Obrolan';

  @override
  String get chat_theater_tool => 'Teater';

  @override
  String chat_regenerate_insufficient_flowers(int cost) {
    return 'Bunga tidak cukup. Membuat ulang memerlukan $cost Bunga.';
  }

  @override
  String get chat_regenerate_paid_title => 'Buat ulang berbayar';

  @override
  String chat_regenerate_paid_confirm(int cost) {
    return 'Jatah buat ulang gratis hari ini sudah habis. Dalam mode saat ini, biaya buat ulang adalah $cost Bunga. Lanjutkan?';
  }

  @override
  String get chat_generic_error => 'Kesalahan';

  @override
  String get chat_regenerate_confirm => 'Konfirmasi';

  @override
  String get comment_add_photo => 'Tambahkan foto';

  @override
  String get comment_error_generic => 'Kesalahan';

  @override
  String creator_profile_report_reason_prompt(String creatorName) {
    return 'Pilih alasan melaporkan “$creatorName”:';
  }

  @override
  String get creator_profile_open_worlds => 'Dunia Terbuka';

  @override
  String get creator_profile_generic_error => 'Kesalahan';

  @override
  String get creator_profile_refresh => 'Muat ulang';

  @override
  String get creator_profile_no_open_worlds =>
      'Kreator ini belum menerbitkan dunia terbuka.';

  @override
  String get creator_profile_unnamed_world => 'Dunia Tanpa Nama';

  @override
  String get creator_program_required_fields =>
      'Harap isi arah kreasi dan alasan mendaftar.';

  @override
  String get creator_program_submitted =>
      'Pengajuan terkirim. Peninjauan memerlukan sekitar 1–3 hari.';

  @override
  String get creator_program_error => 'Kesalahan';

  @override
  String get creator_program_login_required =>
      'Silakan masuk sebelum mendaftar Program Kreator.';

  @override
  String get creator_program_title => 'Program Kreator';

  @override
  String get creator_program_headline =>
      'Biarkan lebih banyak orang menemukan karyamu';

  @override
  String get creator_program_intro =>
      'Jika kamu punya karya publik, kamu boleh mendaftar Program Kreator 《戀戀拾光》. Tim akan meninjau dalam 1–3 hari.';

  @override
  String get creator_program_benefits_title => 'Manfaat program';

  @override
  String get creator_program_benefit_dashboard =>
      'Dasbor kreator: lihat pengikut, karakter publik, total suka, dan pengikut baru bulan ini.';

  @override
  String get creator_program_benefit_fans =>
      'Pengelolaan penggemar: kirim surat, kelola penggemar, dan beri hadiah dengan bungamu.';

  @override
  String get creator_program_benefit_exposure =>
      'Promosi resmi: karakter baru berpeluang tampil di Instagram dan rekomendasi kreator dalam game.';

  @override
  String get creator_program_benefit_monthly =>
      'Hadiah bulanan: terbitkan minimal 3 karakter baru dalam sebulan untuk menerima 520 bunga bulan berikutnya.';

  @override
  String get creator_program_benefit_merch =>
      'Kolaborasi produk fisik: jika karaktermu ikut proyek produk atau kotak hadiah resmi, kamu dapat memperoleh imbalan tunai sesuai proyek.';

  @override
  String creator_program_last_review_note(String reason) {
    return 'Catatan peninjauan sebelumnya: $reason';
  }

  @override
  String get creator_program_apply_heading => 'Daftar bergabung';

  @override
  String get creator_program_direction_label => 'Arah kreasi';

  @override
  String get creator_program_direction_hint =>
      'Misalnya: romansa modern, historis, fantasi, BL, GL…';

  @override
  String get creator_program_reason_label => 'Alasan ingin bergabung';

  @override
  String get creator_program_reason_hint =>
      'Ceritakan bagaimana kamu ingin mengembangkan karakter dan berinteraksi dengan penggemar.';

  @override
  String get creator_program_social_label => 'Tautan media sosial (opsional)';

  @override
  String get creator_program_social_hint =>
      'Instagram, Threads, situs pribadi, dll.';

  @override
  String get creator_program_submit => 'Kirim pengajuan';

  @override
  String get creator_program_public_character_note =>
      'Sebelum mengirim, sistem memeriksa bahwa akunmu memiliki setidaknya 1 karakter publik.';

  @override
  String get creator_program_status_pending => 'Pengajuan sedang ditinjau';

  @override
  String get creator_program_status_pending_desc =>
      'Pengajuanmu diterima. Peninjauan memerlukan sekitar 1–3 hari. Kami akan memberi tahu lewat kotak surat dalam game.';

  @override
  String get creator_program_status_approved => 'Status kreator disetujui ';

  @override
  String get creator_program_status_approved_desc =>
      'Selamat bergabung dengan Program Kreator 《戀戀拾光》! Dasbor, pengelolaan penggemar, dan banner rekomendasi akan terhubung dengan status ini pada fitur mendatang.';

  @override
  String get creator_program_status_suspended => 'Status kreator ditangguhkan';

  @override
  String get creator_program_status_suspended_desc =>
      'Fitur khusus kreator sementara tidak tersedia. Periksa pemberitahuan resmi di kotak surat dalam game.';

  @override
  String get creator_program_status_revoked => 'Status kreator dicabut';

  @override
  String get creator_program_status_revoked_desc =>
      'Fitur khusus kreator tidak tersedia. Jika ada pertanyaan, hubungi dukungan.';

  @override
  String get creator_program_status_title => 'Status kreator';

  @override
  String creator_program_current_status(String status) {
    return 'Status saat ini: $status';
  }

  @override
  String creator_program_official_note(String reason) {
    return 'Catatan resmi: $reason';
  }

  @override
  String get creator_dashboard_error1 => 'Kesalahan';

  @override
  String get creator_dashboard_access_title1 => 'Dasbor Kreator';

  @override
  String get creator_dashboard_status_notice_title1 =>
      'Creator Dashboard Access Notice';

  @override
  String get creator_dashboard_apply_title1 => 'Daftar Dasbor Kreator';

  @override
  String get creator_dashboard_access_subtitle1 =>
      'Statistik permainan karakter · Pengikut baru dan berhenti · Kelola pengikut';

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
  String get creator_dashboard_my_characters1 => 'Karakter saya';

  @override
  String get creator_dashboard_my_worlds1 => 'Dunia terbuka saya';

  @override
  String get creator_dashboard_create_world1 => 'Buat dunia terbuka';

  @override
  String get creator_dashboard_public_worlds1 => 'Dunia yang diterbitkan';

  @override
  String get creator_dashboard_public_worlds_hint1 =>
      'Other players can explore';

  @override
  String get creator_dashboard_private_worlds1 => 'Dunia pribadi';

  @override
  String get creator_dashboard_private_worlds_hint1 =>
      'Only you can view and edit';

  @override
  String get creator_dashboard_world_drafts1 => 'Draf dunia';

  @override
  String get creator_dashboard_world_drafts_hint1 => 'Worlds not yet finished';

  @override
  String get creator_dashboard_no_drafts1 => 'No drafts yet';

  @override
  String get creator_dashboard_no_worlds1 => 'No worlds yet';

  @override
  String get creator_dashboard_unnamed_world1 => 'Dunia tanpa nama';

  @override
  String get creator_dashboard_delete_world_draft1 => 'Delete world draft';

  @override
  String get creator_dashboard_private_test1 => 'Uji pribadi';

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
  String get creator_dashboard_confirm_send1 => 'Konfirmasi pengiriman';

  @override
  String get creator_dashboard_form_heading1 =>
      'Apply for the Lianlian Shiguang Creator Dashboard';

  @override
  String get creator_dashboard_form_description1 =>
      'Tell us about your creative direction and how you plan to use character analytics and follower management. This is not a partnership contract.';

  @override
  String get creator_dashboard_direction_label1 => 'Arah kreatif';

  @override
  String get creator_dashboard_direction_hint1 =>
      'Misalnya: romansa modern, historis, fantasi, BL, GL…';

  @override
  String get creator_dashboard_reason_label1 =>
      'Alasan mengajukan akses dasbor';

  @override
  String get creator_dashboard_reason_hint1 =>
      'Share your experience and which dashboard features you need';

  @override
  String get creator_dashboard_sending1 => 'Mengirim…';

  @override
  String get creator_dashboard_submit1 => 'Ajukan akses dasbor';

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
  String get creator_support_page_title1 => 'Pusat Bantuan';

  @override
  String get creator_support_new_report1 => 'Laporan baru';

  @override
  String get creator_support_error1 => 'Kesalahan';

  @override
  String get creator_support_no_cases1 => 'Belum ada laporan';

  @override
  String get creator_support_unread1 => 'Belum dibaca';

  @override
  String get creator_support_load_more1 => 'Muat lainnya';

  @override
  String get creator_support_category_label1 => 'Kategori masalah';

  @override
  String get creator_support_character_optional1 =>
      'Karakter terkait (opsional)';

  @override
  String get creator_support_no_character1 => 'Tanpa karakter';

  @override
  String get creator_support_report_title1 => 'Judul laporan';

  @override
  String get creator_support_report_description1 => 'Deskripsi masalah';

  @override
  String creator_support_select_images1(int count) {
    return 'Pilih tangkapan layar ($count/3, masing-masing di bawah 2 MB)';
  }

  @override
  String get creator_support_images_private1 =>
      'Tangkapan layar hanya dapat dilihat kreator dan tim resmi.';

  @override
  String get creator_support_submitting1 => 'Mengirim…';

  @override
  String get creator_support_submit1 => 'Konfirmasi pengiriman';

  @override
  String get creator_support_image_too_large1 =>
      'Gambar lebih dari 2 MB. Pilih gambar lain.';

  @override
  String get creator_support_fill_title_description1 =>
      'Isi judul dan deskripsi.';

  @override
  String get creator_support_case_sent1 => 'Laporan terkirim';

  @override
  String creator_support_case_sent_partial1(int count) {
    return 'Laporan terkirim, tetapi $count tangkapan layar gagal diunggah';
  }

  @override
  String get creator_support_detail_title1 => 'Detail laporan';

  @override
  String get creator_support_image_max1 =>
      'Setiap tangkapan layar harus di bawah 2 MB';

  @override
  String get creator_support_jpg_png_only1 => 'Hanya JPG / PNG';

  @override
  String get creator_support_reply_sent1 => 'Balasan terkirim';

  @override
  String creator_support_reply_sent_partial1(int count) {
    return 'Pesan terkirim, tetapi $count gambar gagal diunggah';
  }

  @override
  String get creator_support_empty_content1 => 'Isi tidak boleh kosong';

  @override
  String get creator_support_recall_message1 => 'Tarik pesan';

  @override
  String get creator_support_delete_message1 => 'Hapus pesan';

  @override
  String get creator_support_recall_warning1 =>
      'Kedua pihak akan melihat “Pesan ini ditarik”; lampiran tidak dapat dilihat.';

  @override
  String get creator_support_delete_warning1 =>
      'Sembunyikan hanya di layar Anda; pihak lain tetap menyimpan pesan.';

  @override
  String get creator_support_cancel1 => 'Batal';

  @override
  String get creator_support_confirm1 => 'Konfirmasi';

  @override
  String get creator_support_operation_success1 => 'Berhasil';

  @override
  String get creator_support_edit_message1 => 'Edit pesan';

  @override
  String creator_support_recall_remaining1(int seconds) {
    return 'Tarik pesan (tersisa $seconds detik)';
  }

  @override
  String get creator_support_recall_expired1 =>
      'Tarik pesan (lebih dari 60 detik)';

  @override
  String get creator_support_case_updated1 => 'Laporan diperbarui';

  @override
  String get creator_support_loading1 => 'Memuat…';

  @override
  String creator_support_creator_uid1(String uid) {
    return 'UID kreator: $uid';
  }

  @override
  String get creator_support_internal_note1 =>
      'Catatan internal (tidak terlihat oleh kreator)';

  @override
  String get creator_support_save_internal_note1 => 'Simpan catatan internal';

  @override
  String get creator_support_case_images1 => 'Tangkapan layar laporan';

  @override
  String get creator_support_official1 => 'Tim Resmi Lianlian Shiguang';

  @override
  String get creator_support_creator1 => 'Kreator';

  @override
  String get creator_support_recalled1 => 'Pesan ini ditarik';

  @override
  String get creator_support_edited1 => 'Diedit';

  @override
  String get creator_support_reply_hint1 => 'Tulis balasan…';

  @override
  String get creator_support_attach_image1 =>
      'Lampirkan tangkapan layar (maks. 3)';

  @override
  String get creator_support_send1 => 'Kirim';

  @override
  String get creator_support_admin_title1 => 'Manajemen Laporan Kreator';

  @override
  String get creator_support_new_reply1 => 'Balasan baru';

  @override
  String get creator_support_load_more_cases1 => 'Muat laporan lainnya';

  @override
  String get creator_support_image_load_error1 =>
      'Gagal memuat tangkapan layar';

  @override
  String get creator_support_edit_hint1 => 'Edit isi pesan';

  @override
  String get creator_support_save1 => 'Simpan';

  @override
  String get creator_support_status_pending1 => 'Menunggu';

  @override
  String get creator_support_status_progress1 => 'Diproses';

  @override
  String get creator_support_status_waiting1 => 'Menunggu informasi';

  @override
  String get creator_support_status_resolved1 => 'Selesai';

  @override
  String get creator_support_cat_character1 => 'Pengelolaan karakter';

  @override
  String get creator_support_cat_ai1 => 'Masalah interaksi karakter AI';

  @override
  String get creator_support_cat_dashboard1 => 'Dasbor kreator';

  @override
  String get creator_support_cat_cooperation1 => 'Kerja sama dan manfaat';

  @override
  String get creator_support_cat_other1 => 'Masalah lainnya';

  @override
  String get desktop_widget_size_small1 => 'Kecil';

  @override
  String get desktop_widget_size_medium1 => 'Sedang';

  @override
  String get desktop_widget_size_large1 => 'Besar';

  @override
  String get desktop_widget_cancel1 => 'Batal';

  @override
  String get desktop_widget_delete1 => 'Hapus';

  @override
  String desktop_widget_days_remaining1(int days) {
    return 'Tersisa $days hari';
  }

  @override
  String get desktop_widget_days_today1 => 'Hari ini';

  @override
  String desktop_widget_days_elapsed1(int days) {
    return '$days hari lalu';
  }

  @override
  String get desktop_widget_daily_quote1 => 'Kutipan hari ini';

  @override
  String get desktop_widget_update_daily1 => 'Perbarui sekali sehari';

  @override
  String get desktop_widget_character_birthday1 => 'Ulang tahun karakter';

  @override
  String get desktop_widget_change1 => 'Ganti';

  @override
  String get desktop_widget_mood1 => 'Suasana hati';

  @override
  String get desktop_widget_current_state1 => 'Kondisi saat ini';

  @override
  String get desktop_widget_location1 => 'Lokasi';

  @override
  String get desktop_widget_relationship1 => 'Hubungan';

  @override
  String get desktop_widget_outfit1 => 'Pakaian';

  @override
  String get desktop_widget_weather1 => 'Cuaca';

  @override
  String get desktop_widget_thought1 => 'Pikiran';

  @override
  String get desktop_widget_action1 => 'Tindakan';

  @override
  String get desktop_widget_affinity1 => 'Tingkat kedekatan';

  @override
  String get desktop_widget_character_status1 => 'Status karakter';

  @override
  String get desktop_widget_no_posts1 => 'Belum ada postingan karakter';

  @override
  String get desktop_widget_crop_position1 => 'Atur posisi karakter';

  @override
  String get desktop_widget_crop_action1 =>
      'Perbesar / geser untuk mengatur bingkai';

  @override
  String get desktop_widget_crop_hint1 =>
      'Gunakan dua jari untuk zoom dan satu jari untuk menggeser tanpa menggulir halaman.';

  @override
  String get desktop_widget_crop_title1 => 'Atur bingkai karakter';

  @override
  String get desktop_widget_reset1 => 'Atur ulang';

  @override
  String get desktop_widget_crop_instructions1 =>
      'Geser dengan satu jari untuk mengatur posisi dan cubit dengan dua jari untuk ukuran. Bingkai menunjukkan tampilan widget.';

  @override
  String desktop_widget_crop_position_scale1(int x, int y, String scale) {
    return 'Posisi: $x% / $y% · Zoom: $scale×';
  }

  @override
  String get desktop_widget_apply1 => 'Terapkan';

  @override
  String get desktop_widget_just_posted1 => 'Baru saja mengunggah';

  @override
  String get desktop_widget_important_day1 => 'Hari penting';

  @override
  String get desktop_widget_no_date1 => 'Tanggal belum dipilih';

  @override
  String get desktop_widget_first_met1 => 'Hari kami bertemu';

  @override
  String get desktop_widget_error1 => 'Kesalahan';

  @override
  String get event_memory_select_character_title1 => 'Pilih karakter';

  @override
  String get event_memory_my_characters1 => 'Karakter saya';

  @override
  String get event_memory_friend_characters1 => 'Karakter teman';

  @override
  String get event_memory_friend_badge1 => 'Teman';

  @override
  String get event_memory_unnamed_character1 => 'Karakter tanpa nama';

  @override
  String get event_memory_generic_error1 => 'Kesalahan';

  @override
  String get memory_collection_title1 => 'Koleksi Kenangan';

  @override
  String get memory_collection_avatar_frames1 => 'Bingkai Avatar';

  @override
  String get memory_collection_stickers1 => 'Stiker';

  @override
  String get memory_collection_memories1 => 'Kenangan';

  @override
  String get memory_collection_try_again1 => 'Silakan coba lagi nanti.';

  @override
  String get memory_collection_error1 => 'Kesalahan';

  @override
  String get memory_collection_chat_background1 => 'Latar Obrolan';

  @override
  String get memory_collection_got_it1 => 'Mengerti';

  @override
  String get memory_collection_not_now1 => 'Jangan sekarang';

  @override
  String get memory_collection_confirm_delete1 => 'Konfirmasi penghapusan';

  @override
  String get memory_collection_close1 => 'Tutup';

  @override
  String get memory_collection_delete1 => 'Hapus';

  @override
  String get memory_collection_image_preparing1 => 'Menyiapkan gambar';

  @override
  String get memory_collection_remove_favorite1 => 'Hapus dari koleksi';

  @override
  String get memory_collection_removed1 => 'Dihapus dari koleksi';

  @override
  String get event_memory_performance_opening1 =>
      'Ada momen yang tetap tinggal,\nmeski cerita telah berakhir.';

  @override
  String get event_memory_performance_generic_error1 => 'Kesalahan';

  @override
  String get event_memory_performance_collected1 => 'Tersimpan';

  @override
  String get event_memory_performance_saving1 => 'Menyimpan…';

  @override
  String get event_memory_performance_save_gallery1 => 'Simpan ke galeri foto';

  @override
  String get event_memory_performance_done1 => 'Selesai';

  @override
  String get event_memory_performance_uncollect_title1 => 'Hapus dari koleksi?';

  @override
  String get event_memory_performance_not_now1 => 'Jangan sekarang';

  @override
  String get event_memory_performance_uncollect1 => 'Hapus dari koleksi';

  @override
  String get event_memory_performance_uncollected1 => 'Dihapus dari koleksi';

  @override
  String get event_memory_performance_login_to_collect1 =>
      'Masuk untuk menyimpan kenangan ini';

  @override
  String get event_memory_performance_web_gallery_unsupported1 =>
      'Versi web belum mendukung penyimpanan langsung ke galeri ponsel';

  @override
  String get event_memory_performance_gallery_permission1 =>
      'Izin akses foto diperlukan untuk menyimpan kenangan ini';

  @override
  String get event_memory_performance_image_not_ready1 =>
      'Gambar kenangan belum siap. Coba lagi';

  @override
  String get event_memory_performance_gallery_saved1 =>
      'Tersimpan ke galeri foto';

  @override
  String get event_memory_performance_skip1 => 'Lewati';

  @override
  String get event_memory_performance_memory_label1 => 'Kenangan';

  @override
  String get event_memory_performance_tap_continue1 =>
      'Ketuk untuk melanjutkan';

  @override
  String get event_memory_performance_tap_show_full1 =>
      'Ketuk untuk menampilkan seluruh teks';

  @override
  String get event_memory_performance_brand_limited_memory1 =>
      'Lianlian Shiguang · Kenangan Terbatas';

  @override
  String get event_ended1 => 'Acara telah berakhir';

  @override
  String get event_default_name1 => 'Acara waktu terbatas';

  @override
  String get event_default_subtitle1 =>
      'Ciptakan kenangan istimewa bersamanya musim ini.';

  @override
  String get event_currency_default1 => 'Mata uang acara';

  @override
  String get event_tasks_today1 => 'Tugas hari ini';

  @override
  String event_tasks_subtitle1(String currency) {
    return 'Selesaikan tugas, kumpulkan $currency, dan buka konten eksklusif.';
  }

  @override
  String get event_milestones_title1 => 'Progres kumulatif';

  @override
  String event_milestones_subtitle1(String currency) {
    return 'Kumpulkan $currency untuk hadiah eksklusif acara.';
  }

  @override
  String get event_memory_title1 => 'Kenangan eksklusif';

  @override
  String get event_memory_subtitle1 => 'Simpan kenangan khusus dari acara ini.';

  @override
  String get event_shop_title1 => 'Toko acara';

  @override
  String event_shop_subtitle1(String currency) {
    return 'Tukar $currency dengan hadiah eksklusif.';
  }

  @override
  String get event_info_title1 => 'Detail acara';

  @override
  String get event_info_default1 =>
      'Selesaikan tugas tertentu untuk mendapatkan mata uang acara.\nHadiah ditambahkan sesuai aturan acara.\nSisa mata uang setelah acara berakhir diproses sesuai aturan.';

  @override
  String get event_generic_error1 => 'Kesalahan';

  @override
  String get event_task_default1 => 'Tugas acara';

  @override
  String get event_claimed1 => 'Diklaim';

  @override
  String get event_claim1 => 'Klaim';

  @override
  String get event_in_progress1 => 'Sedang berlangsung';

  @override
  String get event_reward_default1 => 'Hadiah eksklusif';

  @override
  String get event_product_default1 => 'Item acara';

  @override
  String get event_cancel1 => 'Batal';

  @override
  String get event_confirm_exchange1 => 'Konfirmasi penukaran';

  @override
  String get event_limited_product1 => 'Item eksklusif';

  @override
  String event_insufficient_currency1(String currency) {
    return '$currency tidak cukup';
  }

  @override
  String get event_close1 => 'Tutup';

  @override
  String event_redeemed_count_limit1(int count, int max) {
    return 'Ditukar $count / $max kali';
  }

  @override
  String event_redeemed_count1(int count) {
    return 'Ditukar $count kali';
  }

  @override
  String get event_redeemed1 => 'Ditukar';

  @override
  String get event_exchange1 => 'Tukar';

  @override
  String get login_account_deletion_started1 =>
      'Penghapusan akun sedang diproses';

  @override
  String get login_account_deletion_expired_description1 =>
      'Batas waktu tiga hari untuk membatalkan penghapusan telah berakhir. Akun ini tidak dapat dipulihkan lagi. Hubungi dukungan jika memerlukan bantuan.';

  @override
  String get login_account_deletion_confirm1 => 'OK';

  @override
  String get event_memory_limited_title1 => 'Kenangan Eksklusif';

  @override
  String get moment_detail_add_photo1 => 'Tambahkan foto';

  @override
  String get moment_detail_error1 => 'Kesalahan';

  @override
  String get notification_claim_before_delete1 =>
      'Klaim bunga sebelum menghapus pesan hadiah';

  @override
  String get notification_error1 => 'Kesalahan';

  @override
  String get notification_creator_gift_already_claimed1 =>
      'Bunga ini sudah diklaim';

  @override
  String notification_creator_gift_claim_success1(Object amount) {
    return 'Berhasil mengklaim $amount bunga!';
  }

  @override
  String get notification_creator_gift_title1 => 'Hadiah Kreator';

  @override
  String notification_creator_gift_amount1(Object amount) {
    return '$amount bunga';
  }

  @override
  String get notification_creator_gift_claimed1 => 'Sudah diklaim';

  @override
  String get notification_creator_gift_claiming1 => 'Sedang mengklaim…';

  @override
  String get notification_creator_gift_claim_button1 => 'Klaim Bunga';

  @override
  String get notification_support_subject1 => 'Judul yang dikirim pemain';

  @override
  String get notification_support_content1 => 'Isi yang dikirim pemain';

  @override
  String get notification_support_reported1 => 'Konten yang dilaporkan';

  @override
  String get notification_support_reply1 => 'Balasan dukungan';

  @override
  String get notification_share_mail1 => 'Bagikan pesan';

  @override
  String get notification_original_question1 => 'Pertanyaan awal Anda';

  @override
  String get notification_preferences_chat_title1 => 'Obrolan karakter';

  @override
  String get notification_preferences_chat_subtitle1 =>
      'Notifikasi push untuk balasan karakter';

  @override
  String get notification_preferences_moments_title1 => 'Postingan baru';

  @override
  String get notification_preferences_moments_subtitle1 =>
      'Postingan baru dari kreator dan karakter yang kamu ikuti';

  @override
  String get notification_preferences_social_title1 => 'Notifikasi sosial';

  @override
  String get notification_preferences_social_subtitle1 =>
      'Suka, komentar, ikuti, dan interaksi karakter';

  @override
  String get notification_preferences_announcements_title1 =>
      'Pengumuman resmi';

  @override
  String get notification_preferences_announcements_subtitle1 =>
      'Notifikasi pengumuman resmi umum';

  @override
  String get notification_preferences_events_title1 => 'Pengingat acara';

  @override
  String get notification_preferences_events_subtitle1 =>
      'Notifikasi saat acara akan segera berakhir';

  @override
  String get notification_preferences_save_failed1 =>
      'Gagal menyimpan pengaturan notifikasi. Coba lagi nanti.';

  @override
  String get notification_preferences_page_title1 => 'Preferensi notifikasi';

  @override
  String get notification_preferences_login_required1 =>
      'Silakan masuk ke akunmu terlebih dahulu';

  @override
  String get notification_preferences_load_failed1 =>
      'Gagal memuat preferensi notifikasi. Coba lagi nanti.';

  @override
  String get notification_preferences_footer1 =>
      'Pengaturan ini disinkronkan di semua perangkat dengan akun pemain yang sama. Izin notifikasi sistem harus diatur secara terpisah di setiap perangkat. Menonaktifkan notifikasi push tidak akan menghapus kotak surat dalam game atau notifikasi yang sudah diterima.';

  @override
  String get official_studio_text_0011 =>
      'Guide completed, but the viewed status could not sync and may appear again.';

  @override
  String get official_studio_text_0021 => 'Silakan masuk terlebih dahulu';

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
  String get official_studio_text_0101 => 'Pengurusan Pengikut';

  @override
  String get official_studio_text_0111 => 'View and remove followers';

  @override
  String get official_studio_text_0121 => 'Analitik Pencipta';

  @override
  String get official_studio_text_0131 =>
      'Character popularity and total play count';

  @override
  String get official_studio_text_0141 => 'Surat Peminat';

  @override
  String get official_studio_text_0151 => 'Send messages to your followers';

  @override
  String get official_studio_text_0161 => 'Fan Benefits';

  @override
  String get official_studio_text_0171 => 'Gift your own flowers to followers';

  @override
  String get official_studio_text_0181 => 'Ganjaran Pencipta Bulanan';

  @override
  String get official_studio_text_0191 =>
      'Publish 3 new characters to claim 300 flowers';

  @override
  String get official_studio_text_0201 => 'Sepanduk Pencipta';

  @override
  String get official_studio_text_0211 => 'Set your public creator-page banner';

  @override
  String get official_studio_text_0221 => 'Maklumat Kerjasama';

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
  String get official_studio_text_0431 => 'Batal';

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
  String get official_studio_text_1141 => 'Pergi ke Kedai';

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
  String get official_studio_text_1281 => 'Cari Pengikut';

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
  String get official_studio_text_1731 => 'Langkau';

  @override
  String get official_studio_text_1741 => 'Kembali';

  @override
  String get official_studio_text_1751 => 'Selesai';

  @override
  String get official_studio_text_1761 => 'Seterusnya';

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
  String get preference_selection_title1 => 'Pilih tipe karakter favoritmu';

  @override
  String get preference_selection_description1 =>
      'Pilih 3–5 tag yang kamu sukai agar kami bisa merekomendasikan karakter sesuai seleramu.';

  @override
  String get preference_selection_recommendation_note1 =>
      'Preferensi ini hanya digunakan untuk meningkatkan rekomendasi. Kamu tetap bisa menjelajahi jenis karakter lainnya.';

  @override
  String get preference_selection_selected1 => 'Dipilih';

  @override
  String get preference_selection_start1 => 'Mulai jelajahi';

  @override
  String preference_selection_max_error1(int count) {
    return 'Kamu hanya bisa memilih maksimal $count tag.';
  }

  @override
  String get preference_selection_save_failed1 =>
      'Gagal menyimpan preferensi. Coba lagi nanti.';

  @override
  String get preference_group_personality1 => 'Kepribadian';

  @override
  String get preference_group_relationship_age1 => 'Hubungan & perbedaan usia';

  @override
  String get preference_group_story1 => 'Latar cerita';

  @override
  String get preference_tag_gentle1 => 'Lembut';

  @override
  String get preference_tag_cold1 => 'Dingin dan cuek';

  @override
  String get preference_tag_scheming1 => 'Licik';

  @override
  String get preference_tag_tsundere1 => 'Tsundere';

  @override
  String get preference_tag_loyal1 => 'Setia';

  @override
  String get preference_tag_yandere1 => 'Yandere';

  @override
  String get preference_tag_mysterious1 => 'Misterius';

  @override
  String get preference_tag_healing1 => 'Menenangkan';

  @override
  String get preference_tag_gap_moe1 => 'Sisi yang tak terduga';

  @override
  String get preference_tag_older1 => 'Lebih tua';

  @override
  String get preference_tag_younger1 => 'Lebih muda';

  @override
  String get preference_tag_ceo1 => 'CEO dominan';

  @override
  String get preference_tag_school1 => 'Sekolah';

  @override
  String get preference_tag_workplace1 => 'Dunia kerja';

  @override
  String get preference_tag_ancient1 => 'Berlatar sejarah';

  @override
  String get preference_tag_nonhuman1 => 'Nonmanusia';

  @override
  String get private_label1 => 'Privat';

  @override
  String get profile_page_world_tab1 => 'Dunia Terbuka';

  @override
  String get profile_page_login_required1 => 'Silakan masuk terlebih dahulu';

  @override
  String get profile_page_world_load_failed1 =>
      'Gagal memuat dunia. Coba lagi nanti.';

  @override
  String get profile_page_my_worlds1 => 'Dunia Terbuka Saya';

  @override
  String get profile_page_create_world1 => 'Buat Dunia';

  @override
  String get profile_page_worlds_empty1 => 'Belum ada dunia yang dibuat';

  @override
  String get profile_page_worlds_empty_hint1 => 'Buat dunia pertamamu';

  @override
  String get profile_page_world_untitled1 => 'Dunia Tanpa Nama';

  @override
  String get profile_page_world_public1 => 'Publik';

  @override
  String get profile_page_world_private1 => 'Privat';

  @override
  String profile_page_world_character_count1(int count) {
    return '$count karakter';
  }

  @override
  String get profile_page_world_enter_chat1 => 'Masuk Obrolan';

  @override
  String get profile_page_world_edit1 => 'Edit';

  @override
  String get profile_page_create_character1 => 'Buat Karakter';

  @override
  String get profile_page_event_frame_default1 => 'Bingkai Avatar Acara';

  @override
  String get public_worlds_explore_title1 => 'Jelajahi Dunia Publik';

  @override
  String get public_worlds_search_tooltip1 => 'Cari Dunia Terbuka';

  @override
  String get public_worlds_load_failed1 =>
      'Dunia publik sementara tidak dapat dimuat';

  @override
  String get public_worlds_refresh1 => 'Muat ulang';

  @override
  String get public_worlds_empty1 => 'Dunia publik sedang disiapkan. Nantikan!';

  @override
  String get public_worlds_unnamed1 => 'Dunia Tanpa Nama';

  @override
  String get world_explore_subtitle1 =>
      'Masuki berbagai dunia dan jelajahi perjalanan yang berbeda';

  @override
  String get settings_notification_preferences_title1 =>
      'Preferensi notifikasi';

  @override
  String get settings_notification_preferences_subtitle1 =>
      'Pilih jenis notifikasi yang ingin diterima dan sinkronkan antarperangkat';

  @override
  String get settings_admin_section1 => 'Administrasi';

  @override
  String get settings_admin_dashboard1 => 'Dasbor admin';

  @override
  String get settings_admin_tools_subtitle1 => 'Alat pengelolaan internal';

  @override
  String get world_chat_back1 => 'Kembali';

  @override
  String get world_chat_mode_tooltip1 =>
      'Mode balasan (AI dan pengurangan bunga belum terhubung)';

  @override
  String get world_chat_menu1 => 'Menu dunia';

  @override
  String get world_chat_mode_story1 => 'Cerita';

  @override
  String get world_chat_mode_immersive1 => 'Imersif';

  @override
  String get world_chat_mode_resonance1 => 'Resonansi';

  @override
  String get world_chat_mode_interaction1 => 'Interaksi';

  @override
  String world_chat_mode_cost1(String mode, int cost) {
    return '$mode · $cost bunga';
  }

  @override
  String world_memo_read_failed1(String error) {
    return 'Gagal memuat memo: $error';
  }

  @override
  String get world_memo_sync_failed1 =>
      'Sinkronisasi sementara gagal. Menampilkan memo yang dimuat sebelumnya.';

  @override
  String get world_memo_server_no_id1 => 'Server tidak mengembalikan ID memo';

  @override
  String world_memo_save_failed1(String error) {
    return 'Gagal menyimpan: $error';
  }

  @override
  String get world_memo_delete_title1 => 'Hapus memo?';

  @override
  String get world_memo_delete_warning1 =>
      'Tindakan ini tidak dapat dibatalkan.';

  @override
  String get world_memo_cancel1 => 'Batal';

  @override
  String get world_memo_delete1 => 'Hapus';

  @override
  String world_memo_cancel_reminder_failed1(String error) {
    return 'Memo telah dihapus, tetapi pengingat di perangkat lama gagal dibatalkan: $error';
  }

  @override
  String world_memo_delete_failed1(String error) {
    return 'Gagal menghapus: $error';
  }

  @override
  String get world_memo_title1 => 'Memo';

  @override
  String world_memo_world_personal1(String worldName) {
    return '$worldName | Memo pribadi';
  }

  @override
  String get world_memo_sync_notice1 =>
      'Waktu pengingat disinkronkan antarperangkat. Notifikasi push dikirim ke perangkat yang masuk dan mengizinkan notifikasi.';

  @override
  String get world_memo_loading1 => 'Memuat…';

  @override
  String get world_memo_empty1 => 'Belum ada memo. Ketuk + untuk menambahkan.';

  @override
  String world_memo_reminder_date1(String date) {
    return 'Pengingat: $date';
  }

  @override
  String get world_memo_reminder_future1 =>
      'Waktu pengingat harus di masa mendatang';

  @override
  String get world_memo_content_required1 =>
      'Masukkan isi memo terlebih dahulu';

  @override
  String get world_memo_edit_title1 => 'Edit memo';

  @override
  String get world_memo_add_title1 => 'Memo baru';

  @override
  String get world_memo_content_label1 => 'Isi memo';

  @override
  String get world_memo_content_hint1 => 'Tulis sesuatu yang ingin diingat…';

  @override
  String get world_memo_reminder_settings1 => 'Pengaturan pengingat';

  @override
  String get world_memo_no_reminder1 => 'Pengingat belum diatur';

  @override
  String get world_memo_reminder_choose1 =>
      'Pilih tanggal dan waktu untuk pengingat tersinkronisasi';

  @override
  String get world_memo_clear_reminder1 => 'Hapus tanggal pengingat';

  @override
  String get world_memo_save1 => 'Simpan memo';

  @override
  String get world_chat_open_world1 => 'Dunia Terbuka';

  @override
  String get world_chat_flower_sync1 => 'Saldo bunga belum dapat disinkronkan';

  @override
  String get world_chat_web_store_unavailable1 =>
      'Pembelian bunga belum tersedia di web';

  @override
  String get world_chat_sync_unavailable1 =>
      'Sinkronisasi langsung tidak tersedia. Buka ulang obrolan untuk memuat riwayat.';

  @override
  String get world_chat_stopped1 =>
      'Pembuatan dihentikan. Bunga tidak dipotong.';

  @override
  String get world_chat_cannot_stop1 =>
      'Balasan mungkin sudah selesai. Periksa obrolan dan saldo bunga.';

  @override
  String get world_chat_stop_retry1 => 'Gagal menghentikan. Coba lagi.';

  @override
  String get world_chat_connection_failed1 => 'Koneksi gagal';

  @override
  String get world_chat_network_failed1 => 'Jaringan sementara tidak tersedia';

  @override
  String get world_chat_no_regenerate1 =>
      'Belum ada balasan untuk dibuat ulang';

  @override
  String get world_chat_paid_regenerate1 => 'Buat ulang berbayar';

  @override
  String get world_chat_cancel1 => 'Batal';

  @override
  String get world_chat_confirm1 => 'Konfirmasi';

  @override
  String get world_chat_no_continue1 => 'Belum ada cerita untuk dilanjutkan';

  @override
  String get world_chat_no_save1 => 'Belum ada percakapan untuk disimpan';

  @override
  String get world_chat_loading1 => 'Obrolan masih dimuat';

  @override
  String get world_chat_unnamed_character1 => 'Karakter tanpa nama';

  @override
  String get world_chat_bg_wait1 =>
      'Anda bisa mengganti latar setelah obrolan dimuat';

  @override
  String get world_chat_sign_in1 => 'Silakan masuk terlebih dahulu';

  @override
  String get world_chat_choose_mode1 => 'Pilih mode dunia';

  @override
  String get world_chat_mode_charge_expl1 =>
      'Bunga dipotong per balasan berhasil sesuai mode; kegagalan gratis.';

  @override
  String get world_chat_photo_selected1 => 'Foto dipilih';

  @override
  String get world_chat_got_it1 => 'Mengerti';

  @override
  String get world_chat_status_settings1 => 'Pengaturan status dunia';

  @override
  String get world_chat_save_settings1 => 'Simpan pengaturan';

  @override
  String get world_chat_status_saved1 =>
      'Preferensi tampilan status dunia ini disimpan';

  @override
  String get world_chat_not_ready1 => 'Obrolan dunia belum siap';

  @override
  String get world_chat_enter_first1 =>
      'Masuk ke obrolan dunia terlebih dahulu';

  @override
  String get world_chat_photo1 => 'Foto';

  @override
  String get world_chat_profile1 => 'Profil';

  @override
  String get world_chat_interaction1 => 'Interaksi';

  @override
  String get world_chat_theater1 => 'Teater';

  @override
  String get world_chat_status1 => 'Status';

  @override
  String get world_chat_secret1 => 'Bab Rahasia';

  @override
  String get world_chat_mood1 => 'Suasana hati';

  @override
  String get world_chat_outfit1 => 'Pakaian';

  @override
  String get world_chat_relationship1 => 'Hubungan';

  @override
  String get world_chat_thought1 => 'Pikiran';

  @override
  String get world_chat_weather1 => 'Cuaca';

  @override
  String get world_chat_current_state1 => 'Keadaan saat ini';

  @override
  String get world_chat_action1 => 'Tindakan';

  @override
  String get world_chat_affinity1 => 'Kedekatan';

  @override
  String get world_chat_generating1 => 'Dunia perlahan bergerak…';

  @override
  String get world_chat_screenshot1 => 'Bagikan tangkapan layar';

  @override
  String get world_chat_copy1 => 'Salin konten';

  @override
  String get world_chat_copied1 => 'Disalin';

  @override
  String get world_chat_edit1 => 'Edit';

  @override
  String get world_chat_delete1 => 'Hapus';

  @override
  String get world_chat_report1 => 'Laporkan percakapan';

  @override
  String get world_chat_feedback1 => 'Beri masukan';

  @override
  String get world_chat_edit_segment1 => 'Edit bagian karakter';

  @override
  String get world_chat_save1 => 'Simpan';

  @override
  String get world_chat_updated1 => 'Pesan diperbarui';

  @override
  String get world_chat_delete_segment1 => 'Hapus bagian';

  @override
  String get world_chat_deleted_segment1 => 'Bagian dihapus';

  @override
  String get world_chat_edit_message1 => 'Edit pesan';

  @override
  String get world_chat_edit_hint1 => 'Ubah teks Anda';

  @override
  String get world_chat_delete_conversation1 => 'Hapus percakapan';

  @override
  String get world_chat_no_chat1 => 'Belum ada percakapan';

  @override
  String get world_chat_cancel_select1 => 'Batalkan pilihan';

  @override
  String get world_chat_input_hint1 => 'Tuliskan kisah kalian…';

  @override
  String get world_chat_screenshot_done1 => 'Momen spesial Anda siap';

  @override
  String get world_chat_screenshot_style1 => 'Ubah warna tangkapan layar';

  @override
  String get world_chat_reselect1 => 'Pilih ulang';

  @override
  String get world_chat_download_share1 => 'Unduh dan bagikan';

  @override
  String get world_records_summary_title1 => 'Ringkasan Cerita';

  @override
  String world_records_loaded_count1(int count) {
    return '$count pesan dimuat dan diurutkan sesuai alur cerita.';
  }

  @override
  String get world_records_auto_summary_pending1 =>
      'Hanya percakapan yang dimuat yang dapat ditinjau; ringkasan otomatis AI belum tersedia.';

  @override
  String get world_records_empty_story1 => 'Belum ada cerita untuk ditinjau';

  @override
  String get world_records_narrator_name1 => 'Narator Dunia';

  @override
  String get world_records_relationships_title1 => 'Hubungan Karakter';

  @override
  String get world_records_affinity_note1 =>
      'Afeksi dihitung terpisah untuk setiap karakter resmi; NPC sementara tidak mendapat skor.';

  @override
  String get world_records_empty_characters1 => 'Belum ada data karakter resmi';

  @override
  String world_records_affinity_score_with_next1(int score, int next) {
    return 'Afeksi $score / $next';
  }

  @override
  String world_records_affinity_score_only1(int score) {
    return 'Afeksi $score';
  }

  @override
  String world_records_relationship_stage1(int stage) {
    return 'Tahap hubungan $stage';
  }

  @override
  String get world_records_local_memo_read_failed1 =>
      'Gagal memuat catatan lokal';

  @override
  String get world_records_memo_saved_local1 =>
      'Catatan disimpan di perangkat ini';

  @override
  String get world_records_memo_save_failed1 => 'Gagal menyimpan catatan';

  @override
  String get world_records_memo_unsaved1 => 'Catatan belum disimpan';

  @override
  String get world_records_memo_save_before_exit1 => 'Simpan sebelum keluar?';

  @override
  String get world_records_continue_editing1 => 'Lanjut mengedit';

  @override
  String get world_records_save_and_exit1 => 'Simpan dan keluar';

  @override
  String get world_records_world_memo_title1 => 'Catatan untuk dunia ini';

  @override
  String get world_records_save1 => 'Simpan';

  @override
  String get world_records_memo_local_disclaimer1 =>
      'Catatan pribadi | Versi ini hanya disimpan di perangkat ini, tidak dikirim ke AI atau disinkronkan ke perangkat lain.';

  @override
  String get world_records_memo_hint1 =>
      'Catat petunjuk, rencana, atau hal yang ingin kamu sampaikan kepada karakter…';

  @override
  String get world_records_narrator_short1 => 'Narator';

  @override
  String get world_records_summary_service_missing1 =>
      'Layanan ringkasan cerita (worldStoryMemory) belum diterapkan. Terapkan lalu buka kembali.';

  @override
  String get world_records_summary_load_failed1 =>
      'Gagal memuat ringkasan cerita. Coba lagi nanti.';

  @override
  String get world_records_summary_intro1 =>
      'Setiap pertemuan dan pilihan menjadi bagian cerita. Pengalaman dan hubungan penting tercatat di sini seiring berjalannya kisah.';

  @override
  String get world_records_summary_empty1 =>
      'Ceritamu terus berlanjut. Bab-bab menarik akan segera muncul di sini.';

  @override
  String get world_search_title1 => 'Cari percakapan';

  @override
  String get world_search_hint1 => 'Cari tokoh, dialog, atau narasi';

  @override
  String get world_search_clear1 => 'Hapus pencarian';

  @override
  String get world_search_start1 => 'Masukkan kata kunci untuk mulai mencari';

  @override
  String world_search_results1(int count) {
    return 'Ditemukan $count hasil';
  }

  @override
  String get world_search_empty_prompt1 => 'Cari pemain, tokoh, dan narasi';

  @override
  String get world_search_no_results1 => 'Tidak ada percakapan yang cocok';

  @override
  String get world_search_unknown_speaker1 => 'Tokoh tidak dikenal';

  @override
  String get world_search_collapse1 => 'Ciutkan';

  @override
  String get world_search_expand1 => 'Luaskan';

  @override
  String get world_search_scope1 =>
      'Cakupan pencarian: 200 pesan terbaru yang dimuat di obrolan';

  @override
  String get world_menu_subtitle1 => 'Dunia Terbuka · Fitur dirilis bertahap';

  @override
  String get worldAboutUsTitle => 'Tentang Kita';

  @override
  String get worldAboutUsAddMemory => 'Tambah Kenangan';

  @override
  String get worldAboutUsEditMemory => 'Edit Kenangan';

  @override
  String get worldAboutUsAddSharedMemory => 'Tambah Kenangan Bersama';

  @override
  String get worldAboutUsEditSharedMemory => 'Edit Kenangan Bersama';

  @override
  String get worldAboutUsMemoryHint =>
      'Catat hubungan atau peristiwa bersama yang patut diingat dalam kisah dunia ini';

  @override
  String get worldAboutUsCancel => 'Batal';

  @override
  String get worldAboutUsSave => 'Simpan';

  @override
  String get worldAboutUsDelete => 'Hapus';

  @override
  String get worldAboutUsSaved => 'Kenangan bersama disimpan';

  @override
  String worldAboutUsSaveFailed(String error) {
    return 'Gagal menyimpan: $error';
  }

  @override
  String get worldAboutUsSavePermissionHint =>
      ' (Periksa aturan akses Firestore.)';

  @override
  String get worldAboutUsDeleteConfirmTitle => 'Hapus kenangan bersama?';

  @override
  String get worldAboutUsDeleteConfirmBody =>
      'Setelah dihapus, kenangan ini tidak lagi dapat dibaca AI.';

  @override
  String get worldAboutUsDeleted => 'Kenangan bersama dihapus';

  @override
  String worldAboutUsDeleteFailed(String error) {
    return 'Gagal menghapus: $error';
  }

  @override
  String get worldAboutUsSignInRequired =>
      'Masuk terlebih dahulu untuk melihat kenangan bersama.';

  @override
  String get worldAboutUsDescription =>
      'Kenangan bersama dari ruang cerita dunia ini tersimpan di sini.';

  @override
  String worldAboutUsLoadFailed(String error) {
    return 'Gagal memuat kenangan. Periksa izin Firestore: $error';
  }

  @override
  String get worldAboutUsEmpty => 'Belum ada kenangan bersama.';

  @override
  String get worldAboutUsEditTooltip => 'Edit kenangan';

  @override
  String get worldAboutUsDeleteTooltip => 'Hapus kenangan';

  @override
  String get weeklyRecommendations => 'Rekomendasi Minggu Ini';

  @override
  String get profile_delete_confirm_message =>
      'Identitas yang dihapus tidak dapat dipulihkan. Identitas ini akan dilepas dari semua ruang obrolan yang menggunakannya, tetapi riwayat obrolan tetap tersimpan.';

  @override
  String get world_menu_chat_section1 => 'Obrolan';

  @override
  String get world_menu_search1 => 'Cari percakapan';

  @override
  String get world_menu_save_transcript1 => 'Simpan riwayat obrolan';

  @override
  String get world_menu_memories_background1 => 'Kenangan & latar';

  @override
  String get world_menu_relations_section1 => 'Hubungan dunia';

  @override
  String get world_menu_story_summary1 => 'Ringkasan cerita';

  @override
  String get world_menu_relationships1 => 'Hubungan karakter';

  @override
  String get world_menu_memos1 => 'Memo';

  @override
  String get world_menu_memory_section1 => 'Kelola memori';

  @override
  String get world_menu_reset_progress1 => 'Atur ulang progres dunia';

  @override
  String get world_chat_book_confirm1 => 'OK';

  @override
  String get world_custom_scene_title_required1 =>
      'Masukkan judul adegan terlebih dahulu.';

  @override
  String get world_custom_scene_description_required1 =>
      'Masukkan deskripsi adegan terlebih dahulu.';

  @override
  String get world_custom_scene_save_failed1 =>
      'Gagal menyimpan. Coba lagi nanti.';

  @override
  String get world_custom_scene_edit_title1 => 'Edit Adegan';

  @override
  String get world_custom_scene_add_title1 => 'Tambah Adegan';

  @override
  String get world_discovery_share_desc1 =>
      'Masuki dunia terbuka karya kreator dan mulailah kisahmu sendiri.';

  @override
  String world_discovery_share_text1(
      String title, String description, String link) {
    return 'Lianlian Shiguang · Undangan Dunia Terbuka\n\n“$title”\n\n$description\n\nJelajahi sekarang: $link';
  }

  @override
  String get world_discovery_brand1 => 'Lianlian Shiguang';

  @override
  String get world_discovery_invite1 => 'Undangan Dunia Terbuka';

  @override
  String get world_discovery_scan1 => 'Pindai untuk mengunduh';

  @override
  String get world_discovery_cancel1 => 'Batal';

  @override
  String get world_discovery_share_button1 => 'Bagikan kartu undangan';

  @override
  String get world_discovery_share_missing_card1 =>
      'Kartu undangan dunia terbuka tidak ditemukan';

  @override
  String get world_discovery_share_image_failed1 =>
      'Tidak dapat membuat gambar untuk dibagikan';

  @override
  String get world_discovery_share_failed1 =>
      'Gagal membagikan kartu undangan. Coba lagi.';

  @override
  String get world_discovery_story_open1 => 'Awal cerita';

  @override
  String get world_discovery_story_unset1 => 'Awal cerita belum diatur';

  @override
  String get world_discovery_first_unset1 => 'Kalimat pembuka belum diatur';

  @override
  String get world_discovery_background_title1 => 'Latar dan penjelasan dunia';

  @override
  String world_discovery_era1(String era) {
    return 'Latar waktu: $era';
  }

  @override
  String get world_discovery_background_unset1 => 'Latar dunia belum diatur';

  @override
  String get world_discovery_background_full1 => 'Latar dunia lengkap';

  @override
  String get world_discovery_people_unset1 => 'Belum ada karakter';

  @override
  String get world_discovery_people_intro1 => 'Perkenalan karakter';

  @override
  String get world_discovery_appearance_unset1 => 'Penampilan tidak tersedia';

  @override
  String get world_discovery_creator_unset1 => 'Belum ada informasi kreator';

  @override
  String get world_discovery_creator1 => 'Kreator';

  @override
  String get world_discovery_creator_load_failed1 =>
      'Gagal memuat informasi kreator';

  @override
  String world_discovery_world_load_failed1(String error) {
    return 'Gagal memuat dunia terbuka: $error';
  }

  @override
  String get world_discovery_unpublished1 => 'Dunia ini belum dipublikasikan';

  @override
  String get world_discovery_open_world1 => 'Dunia Terbuka';

  @override
  String get world_discovery_share_tooltip1 => 'Bagikan dunia terbuka';

  @override
  String get world_discovery_world_background1 => 'Latar Dunia';

  @override
  String get world_edit_custom_status_title1 =>
      'Format balasan / bilah status khusus';

  @override
  String get world_edit_custom_status_hint1 =>
      'Opsional. Atur templat bilah status untuk interaksi dunia, misalnya waktu, lokasi, atau status karakter. Konten ini bukan bagian dari deskripsi publik.';

  @override
  String get world_edit_custom_status_field1 => 'Isi bilah status khusus';

  @override
  String get world_discovery_not_playable1 =>
      'Dunia terbuka ini belum dapat dimainkan.';

  @override
  String get world_discovery_enter1 => 'Masuk ke Dunia';

  @override
  String get world_edit_login_required1 => 'Silakan masuk terlebih dahulu';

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
  String get world_edit_save_draft_question1 => 'Simpan draf?';

  @override
  String get world_edit_save_draft_explain1 =>
      'Simpan dunia ini sebelum keluar? Perubahan yang belum disimpan akan hilang.';

  @override
  String get world_edit_discard1 => 'Jangan simpan';

  @override
  String get world_edit_cancel1 => 'Batal';

  @override
  String get world_edit_save_draft1 => 'Simpan draf';

  @override
  String get world_edit_world_name1 => 'Nama dunia terbuka *';

  @override
  String get world_edit_world_images1 =>
      'World images (up to 6; first image is the cover)';

  @override
  String get world_edit_cover1 => 'Sampul';

  @override
  String get world_edit_set_cover1 => 'Jadikan sampul';

  @override
  String get world_edit_short_pitch1 =>
      'One-line card description (optional, up to 60 characters)';

  @override
  String get world_edit_public_summary1 => 'Public world description ';

  @override
  String get world_edit_creator_message_optional1 =>
      'Pesan dari Kreator (Opsional)';

  @override
  String get world_discovery_creator_message1 => 'Pesan dari Kreator';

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
  String get world_edit_main_characters1 => 'Tokoh utama';

  @override
  String get world_edit_main_subtitle1 =>
      'Important characters who appear frequently in this world';

  @override
  String get world_edit_npc_subtitle1 =>
      'Other characters who may become interaction partners as the story unfolds';

  @override
  String world_edit_people_count1(int count) {
    return '$count tokoh';
  }

  @override
  String get world_edit_role_unset1 => 'Role / occupation not set';

  @override
  String get world_edit_remove_person1 => 'Remove character';

  @override
  String world_edit_add_person1(String type) {
    return 'Tambah $type';
  }

  @override
  String get world_edit_add_secret1 => 'Tambah bab rahasia';

  @override
  String get world_edit_edit_secret1 => 'Edit bab rahasia';

  @override
  String get world_edit_chapter_title1 => 'Judul bab *';

  @override
  String get world_edit_unlock_condition1 =>
      'Unlock condition (description for server evaluation) *';

  @override
  String get world_edit_secret_content1 => 'Konten rahasia *';

  @override
  String get world_edit_confirm1 => 'Konfirmasi';

  @override
  String get world_edit_story_opening1 => 'Pembukaan cerita *';

  @override
  String get world_edit_first_line1 => 'Kalimat pertama cerita *';

  @override
  String get world_edit_secret_chapters1 => 'Bab rahasia';

  @override
  String get world_edit_secret_explain1 =>
      'Secret chapters are stored privately. Publishing the world does not reveal them; players must meet story conditions to unlock them.';

  @override
  String get world_edit_add_secret_max1 => 'Add secret chapter (up to 12)';

  @override
  String get world_edit_publish_settings1 => 'Pengaturan publikasi';

  @override
  String get world_edit_private_world1 => 'Dunia privat';

  @override
  String get world_edit_private_world_desc1 =>
      'Hanya Anda yang dapat bermain dan menguji; pemain lain tidak bisa masuk';

  @override
  String get world_edit_public_world1 => 'Dunia publik';

  @override
  String get world_edit_public_world_desc1 =>
      'Pemain lain dapat masuk dengan alur cerita masing-masing';

  @override
  String get world_edit_create_world1 => 'Buat dunia terbuka';

  @override
  String get world_edit_basic_tab1 => 'Pengaturan dasar';

  @override
  String get world_edit_characters_tab1 => 'Tokoh dunia';

  @override
  String get world_edit_story_tab1 => 'Pengaturan cerita';

  @override
  String get world_edit_publish_world1 => 'Terbitkan dunia terbuka';

  @override
  String get world_edit_name_required1 => 'Masukkan nama tokoh terlebih dahulu';

  @override
  String world_edit_edit_person1(String type) {
    return 'Edit $type';
  }

  @override
  String get world_edit_upload_photo1 => 'Unggah foto tokoh (opsional)';

  @override
  String get world_edit_allow_photo1 =>
      'Allow generating other images from this character\'s photo';

  @override
  String get world_edit_allow_photo_explain1 =>
      'Use this character\'s photo as a reference only when appropriate for the story. Chatting and ordinary gifts still work if disabled. Set separately for each character.';

  @override
  String get world_edit_name1 => 'Nama *';

  @override
  String get world_edit_gender1 => 'Jenis kelamin / gender';

  @override
  String get world_edit_birthday1 => 'Tanggal lahir (mis. 16 Mei)';

  @override
  String get world_edit_age1 => 'Usia';

  @override
  String get world_edit_role1 => 'Peran / pekerjaan';

  @override
  String get world_edit_appearance1 => 'Penampilan';

  @override
  String get world_edit_personality1 => 'Kepribadian dan profil';

  @override
  String get world_edit_background1 => 'Masa lalu';

  @override
  String get world_edit_relationships1 => 'Hubungan dengan tokoh lain';

  @override
  String get world_edit_speech_style1 => 'Gaya bicara / nada';

  @override
  String get world_edit_dialogue_examples1 => 'Contoh dialog (untuk AI)';

  @override
  String get world_edit_save_person1 => 'Simpan pengaturan tokoh';

  @override
  String get world_edit_tag_mystery1 => 'Ketegangan';

  @override
  String get world_edit_tag_horror1 => 'Horor';

  @override
  String get world_edit_tag_romance1 => 'Romansa';

  @override
  String get world_edit_tag_modern_fantasy1 => 'Fantasi urban';

  @override
  String get world_edit_tag_school1 => 'Sekolah';

  @override
  String get world_edit_tag_ensemble1 => 'Banyak tokoh';

  @override
  String get world_edit_tag_adventure1 => 'Petualangan';

  @override
  String get world_edit_tag_daily1 => 'Keseharian';

  @override
  String get world_edit_tag_detective1 => 'Misteri';

  @override
  String get world_edit_tag_otherworld1 => 'Dunia lain';

  @override
  String get chooseNpc1 => 'Pilih NPC';

  @override
  String get chooseInteractionTarget1 => 'Pilih teman interaksi';

  @override
  String get unnamedCharacter1 => 'Karakter tanpa nama';

  @override
  String get chooseTargetFirst1 => 'Pilih teman interaksi terlebih dahulu';

  @override
  String get confirmGift1 => 'Konfirmasi hadiah';

  @override
  String giftConfirmDetail1(String target, String gift, int cost) {
    return 'Kirim $gift kepada $target seharga $cost bunga. Poin hanya dipotong setelah AI berhasil merespons.';
  }

  @override
  String get cancel1 => 'Batal';

  @override
  String get send1 => 'Kirim';

  @override
  String get sendLocationTitle1 => 'Kirim lokasi (3 bunga)';

  @override
  String get customLocation1 => 'Lokasi khusus';

  @override
  String get confirm1 => 'Konfirmasi';

  @override
  String get cafe1 => 'Kafe';

  @override
  String get park1 => 'Taman';

  @override
  String get restaurant1 => 'Restoran';

  @override
  String get street1 => 'Jalan';

  @override
  String get giftHeart1 => 'Hati';

  @override
  String get giftFlower1 => 'Bunga';

  @override
  String get giftSun1 => 'Matahari';

  @override
  String get giftConfetti1 => 'Konfeti';

  @override
  String get giftCoffee1 => 'Kopi';

  @override
  String get giftCake1 => 'Kue';

  @override
  String get interactionPlayTitle1 => 'Interaksi';

  @override
  String interactionTargetLabel1(String target) {
    return 'Teman interaksi: $target';
  }

  @override
  String get intimateInteraction1 => 'Interaksi dekat';

  @override
  String get poke1 => 'Colek';

  @override
  String get hug1 => 'Peluk';

  @override
  String get holdHands1 => 'Bergandengan tangan';

  @override
  String get gifts1 => 'Hadiah';

  @override
  String get funActivities1 => 'Aktivitas seru';

  @override
  String get sendLocation1 => 'Kirim lokasi';

  @override
  String get diceDuel1 => 'Duel dadu';

  @override
  String get world_profile_name_too_long1 =>
      'Nama karakter dalam dunia maksimal 40 karakter. Persingkat sebelum menyimpan.';

  @override
  String get world_profile_identity_too_long1 =>
      'Detail karakter dalam dunia melebihi 2.000 karakter. Persingkat sebelum menyimpan.';

  @override
  String get world_relationship_live_title1 => 'Hubungan Karakter';

  @override
  String get world_relationship_live_load_failed1 =>
      'Gagal memuat data hubungan. Periksa izin Firestore.';

  @override
  String get world_relationship_live_no_people1 =>
      'Belum ada karakter yang dibuat di dunia ini.';

  @override
  String get world_relationship_live_not_met1 =>
      'Hubungan saat ini: Belum bertemu';

  @override
  String get world_relationship_live_first_meeting1 => 'Pertemuan pertama';

  @override
  String world_relationship_live_current_relation1(String relation) {
    return 'Hubungan saat ini: $relation';
  }

  @override
  String get world_relationship_live_thought_title1 =>
      'Pikiran saat ini tentang pemain';

  @override
  String get world_relationship_live_thought_pending1 =>
      'Kesan akan terbentuk melalui interaksi berikutnya.';

  @override
  String world_scene_full_load_error1(String error) {
    return 'Gagal memuat adegan: $error';
  }

  @override
  String get world_scene_full_delete_title1 => 'Hapus adegan';

  @override
  String world_scene_full_delete_confirm1(String title) {
    return 'Hapus “$title”?';
  }

  @override
  String get world_scene_full_cancel1 => 'Batal';

  @override
  String get world_scene_full_delete1 => 'Hapus';

  @override
  String world_scene_full_delete_error1(String error) {
    return 'Gagal menghapus adegan: $error';
  }

  @override
  String get world_scene_full_missing_fields1 =>
      'Isi judul dan deskripsi adegan terlebih dahulu.';

  @override
  String world_scene_full_activate_error1(String error) {
    return 'Gagal memulai adegan: $error';
  }

  @override
  String get world_scene_full_end_title1 => 'Akhiri adegan';

  @override
  String get world_scene_full_end_confirm1 =>
      'Akhiri adegan yang sedang berlangsung?';

  @override
  String world_scene_full_end_error1(String error) {
    return 'Gagal mengakhiri adegan: $error';
  }

  @override
  String get world_scene_full_unnamed1 => 'Adegan tanpa judul';

  @override
  String world_scene_full_opening1(String opening) {
    return 'Pembuka: $opening';
  }

  @override
  String get world_scene_full_edit1 => 'Edit';

  @override
  String get world_scene_full_start1 => 'Mulai adegan';

  @override
  String get world_scene_full_creator_empty1 => 'Belum ada adegan kreator';

  @override
  String get world_scene_full_custom_empty1 => 'Kamu belum membuat adegan';

  @override
  String get world_scene_full_add1 => 'Adegan baru';

  @override
  String get world_scene_full_page_title1 => 'Adegan';

  @override
  String get world_scene_full_creator_tab1 => 'Adegan kreator';

  @override
  String get world_scene_full_custom_tab1 => 'Adegan saya';

  @override
  String world_scene_full_active1(String title) {
    return 'Adegan aktif: $title';
  }

  @override
  String get world_scene_required1 => 'Masukkan judul dan deskripsi adegan';

  @override
  String get world_scene_title1 => 'Adegan';

  @override
  String get world_scene_beta_notice1 =>
      'Beta adegan dunia: adegan dimulai melalui AI obrolan dunia. Penyimpanan khusus adegan dan API pembuka resmi belum tersedia.';

  @override
  String get world_scene_creator_scenes1 => 'Adegan kreator';

  @override
  String get world_scene_no_creator_scenes1 =>
      'Belum ada adegan kreator yang tersedia di dunia ini';

  @override
  String get world_scene_custom_scenes1 => 'Buat adegan sendiri';

  @override
  String get world_scene_name1 => 'Judul adegan';

  @override
  String get world_scene_setup1 =>
      'Latar, lokasi, karakter, dan situasi pembuka';

  @override
  String get world_scene_start1 => 'Mulai adegan';

  @override
  String get worldSearchTitle1 => 'Cari dunia terbuka';

  @override
  String get worldSearchHint1 => 'Cari nama dunia, kreator, atau tag';

  @override
  String get worldSearchClear1 => 'Hapus pencarian';

  @override
  String get worldSearchEmpty1 => 'Tidak ada dunia terbuka yang cocok';

  @override
  String get worldSearchTrending1 => 'Dunia populer';

  @override
  String get worldSearchResults1 => 'Hasil pencarian';

  @override
  String get worldSearchUnnamed1 => 'Dunia tanpa nama';

  @override
  String worldSearchCreator1(String creator) {
    return 'Kreator: $creator';
  }

  @override
  String get world_secret_chapters_title1 => 'Bab Rahasia';

  @override
  String get world_secret_chapters_close1 => 'Tutup';

  @override
  String get world_secret_chapters_read_failed1 =>
      'Bab rahasia belum dapat dibaca saat ini';

  @override
  String get world_secret_chapters_retry1 =>
      'Gagal memuat. Ketuk untuk mencoba lagi';

  @override
  String get world_secret_chapters_empty1 =>
      'Kreator belum menambahkan bab rahasia';

  @override
  String world_secret_chapters_locked_chapter1(String number) {
    return 'Bab $number · ???';
  }

  @override
  String get world_secret_chapters_unlocked1 => 'Terbuka · Ketuk untuk membaca';

  @override
  String get world_secret_chapters_locked1 =>
      'Terkunci · Terus jelajahi cerita';

  @override
  String world_timeline_load_failed1(String error) {
    return 'Gagal memuat ringkasan cerita: $error';
  }

  @override
  String get world_timeline_edit_summary1 => 'Edit ringkasan cerita';

  @override
  String get world_timeline_cancel1 => 'Batal';

  @override
  String get world_timeline_save1 => 'Simpan';

  @override
  String world_timeline_save_failed1(String error) {
    return 'Gagal menyimpan: $error';
  }

  @override
  String get world_timeline_delete_summary1 => 'Hapus ringkasan';

  @override
  String get world_timeline_delete_confirm1 => 'Hapus catatan cerita ini?';

  @override
  String get world_timeline_delete1 => 'Hapus';

  @override
  String world_timeline_delete_failed1(String error) {
    return 'Gagal menghapus: $error';
  }

  @override
  String get world_timeline_our_story1 => 'Kisah Kita';

  @override
  String get world_timeline_retry1 => 'Coba lagi';

  @override
  String get world_timeline_empty1 =>
      'Cerita masih berlanjut. Catatan baru akan muncul seiring perkembangan cerita.';

  @override
  String get world_timeline_recent1 => 'Catatan terbaru';

  @override
  String get world_timeline_edit1 => 'Edit';

  @override
  String get echo_login_to_post1 => 'Masuk untuk meninggalkan gema waktu';

  @override
  String get echo_limit1 =>
      'Setiap pemain dapat meninggalkan maksimal 3 gema di dunia terbuka yang sama';

  @override
  String get echo_count_fail1 =>
      'Tidak dapat memeriksa jumlah gema. Coba lagi nanti.';

  @override
  String get echo_compose_title1 => 'Tinggalkan Gema Waktu';

  @override
  String get echo_compose_desc1 =>
      'Pilih kartu yang disukai lalu tulis pesan yang ingin ditinggalkan.';

  @override
  String get echo_compose_hint1 =>
      'Apa yang ingin kamu sampaikan di dunia ini?';

  @override
  String get echo_send1 => 'Kirim Gema';

  @override
  String get echo_player1 => 'Pemain';

  @override
  String get echo_sent1 => 'Gema waktu berhasil dikirim';

  @override
  String get echo_post_fail1 => 'Gagal mengirim. Periksa izin dan koneksi.';

  @override
  String get echo_login1 => 'Silakan masuk';

  @override
  String get echo_like_fail1 => 'Gagal menyukai';

  @override
  String get echo_delete_title1 => 'Hapus gema waktu ini?';

  @override
  String get echo_delete_warning1 => 'Tindakan ini tidak dapat dibatalkan.';

  @override
  String get echo_cancel1 => 'Batal';

  @override
  String get echo_delete1 => 'Hapus';

  @override
  String get echo_deleted1 => 'Gema waktu dihapus';

  @override
  String get echo_delete_fail1 => 'Gagal menghapus';

  @override
  String get echo_reason_inappropriate1 => 'Konten tidak pantas';

  @override
  String get echo_reason_harassment1 => 'Pelecehan atau serangan';

  @override
  String get echo_reason_spam1 => 'Spam';

  @override
  String get echo_reason_other1 => 'Lainnya';

  @override
  String get echo_report_title1 => 'Laporkan Gema Waktu';

  @override
  String get echo_already_reported1 => 'Gema ini sudah kamu laporkan';

  @override
  String get echo_report_received1 => 'Laporan diterima';

  @override
  String get echo_report_fail1 => 'Gagal melaporkan';

  @override
  String get echo_options1 => 'Opsi gema';

  @override
  String get echo_delete_option1 => 'Hapus gema';

  @override
  String get echo_report_option1 => 'Laporkan gema';

  @override
  String get echo_wall_title1 => 'Gema Waktu';

  @override
  String get echo_add1 => 'Tinggalkan gema';

  @override
  String get echo_load_fail1 => 'Gagal memuat gema. Periksa izin Firestore.';

  @override
  String get echo_empty1 => 'Belum ada gema. Tinggalkan cerita pertama.';

  @override
  String get store_pack_30_name1 => 'Paket Pertemuan Pertama';

  @override
  String get store_pack_70_name1 => 'Paket Awal Asmara';

  @override
  String get store_pack_120_name1 => 'Paket Degup Hati';

  @override
  String get store_pack_190_name1 => 'Paket Cinta Membara';

  @override
  String get store_pack_250_name1 => 'Paket Belahan Jiwa';

  @override
  String get store_pack_330_name1 => 'Paket Kesetiaan';

  @override
  String get store_pack_450_name1 => 'Paket Kepercayaan';

  @override
  String get store_pack_520_name1 => 'Paket Aku Cinta Kamu';

  @override
  String get store_pack_690_name1 => 'Paket Bulan Madu';

  @override
  String get store_pack_720_name1 => 'Paket Janji';

  @override
  String get store_pack_750_name1 => 'Paket Bersama';

  @override
  String get store_pack_830_name1 => 'Paket Cinta Mendalam';

  @override
  String get store_pack_990_name1 => 'Paket Cinta Abadi';

  @override
  String get store_pack_1050_name1 => 'Paket Satu-satunya';

  @override
  String get store_pack_1290_name1 => 'Paket Cinta Sejati';

  @override
  String get store_pack_1314_name1 => 'Paket Seumur Hidup';

  @override
  String get store_pack_1930_name1 => 'Paket Ikrar';

  @override
  String get store_pack_2990_name1 => 'Paket Kekasih Abadi';

  @override
  String get characterEditWorldLore => 'Latar Dunia (Pengaturan Backend)';

  @override
  String get characterEditWorldLoreDescription =>
      'Latar belakang dunia, aturan, lokasi, dan peristiwa untuk permainan peran AI. Konten ini tidak ditampilkan pada kartu profil karakter.';

  @override
  String get characterEditWorldLoreHint =>
      'Contoh: latar belakang dunia, faksi dan organisasi, aturan khusus, peristiwa penting…';

  @override
  String get shop_monthly_v2_name => 'Janji Cahaya Bulan';

  @override
  String get shop_monthly_v2_renewal =>
      'Berlaku 30 hari. Perpanjangan manual, tanpa tagihan otomatis.';

  @override
  String get monthly_v2_daily_title => 'Hadiah harian';

  @override
  String get monthly_v2_daily_desc =>
      'Klaim 30 Bunga setiap hari di Buku Harian Debaran Hati selama 30 hari masa aktif kartu.';

  @override
  String get monthly_v2_topup_title => 'Bonus isi ulang anggota';

  @override
  String get monthly_v2_topup_desc =>
      'Dapatkan tambahan 5% pada setiap paket Bunga selama masa aktif, tanpa batas pembelian. Dapat digabung dengan bonus pembelian pertama tiap paket.';

  @override
  String get monthly_v2_collection_title => 'Koleksi eksklusif';

  @override
  String get monthly_v2_collection_desc =>
      'Bingkai avatar, 8 stiker dan latar obrolan. Klaim dari kotak surat untuk disimpan selamanya. Setiap set hanya dapat diklaim sekali.';

  @override
  String get monthly_v2_badge_title => 'Lencana Janji Cahaya Bulan';

  @override
  String get monthly_v2_badge_desc =>
      'Ditampilkan selama kartu aktif dan disembunyikan saat berakhir.';

  @override
  String get monthly_v2_max_total =>
      'Hingga 1.150 Bunga jika diklaim setiap hari';

  @override
  String get shop_v2_preview =>
      'Pratinjau uji 1 Desember · Gunakan pembayaran uji platform';

  @override
  String shop_first_bonus_percent(int percent) {
    return 'Pertama +$percent%';
  }

  @override
  String shop_member_bonus_percent(int percent) {
    return 'Anggota +$percent%';
  }

  @override
  String get monthly_v2_task_locked =>
      'Aktifkan Janji Cahaya Bulan untuk membuka tugas ini.';

  @override
  String get heartbeat_tasks_load_failed =>
      'Gagal memuat tugas. Kembali dan coba lagi.';

  @override
  String get passGuideV2Title => 'Untuk siapa kartu ini?';

  @override
  String get passGuideV2Content =>
      'Jika kamu mengobrol setiap hari, sering mengisi ulang atau suka mengoleksi, kartu ini membantu mengatur anggaran obrolan. Jika hadiah gratis sudah cukup, kamu tidak perlu membelinya.';

  @override
  String get monthly_v2_collection_claim =>
      'Klaim koleksi eksklusif dari kotak surat.';

  @override
  String reward_claim_named(String name) {
    return 'Diklaim: $name';
  }

  @override
  String get comment_photo_reload => 'Muat ulang';

  @override
  String get limited_memory_permission =>
      'Memori ini belum dapat dibuat. Periksa syarat acara dan karakter.';

  @override
  String get limited_memory_conditions =>
      'Acara, biaya, atau saldo bunga mungkin berubah. Periksa dan coba lagi.';

  @override
  String get limited_memory_data_changed =>
      'Data berubah. Periksa kembali gambar karakter dan pengaturan acara.';

  @override
  String get limited_memory_status_unknown =>
      'Hasil belum dapat dikonfirmasi. Periksa status lagi.';

  @override
  String get limited_memory_refunded =>
      'Pembuatan terakhir gagal. Pengembalian dana selesai.';

  @override
  String get limited_memory_generate_again => 'Buat lagi kenangan eksklusif';

  @override
  String get limited_memory_generate => 'Buat kenangan eksklusif';

  @override
  String limited_memory_confirm_cost(int cost) {
    return 'Biaya $cost bunga. Setiap kartu bisa berbeda. Kartu tersimpan tidak ditimpa; kegagalan dikembalikan otomatis. Buat sekarang?';
  }

  @override
  String get limited_memory_confirm_generate => 'Konfirmasi pembuatan';

  @override
  String get limited_memory_pending_short =>
      'Memori sedang diproses. Periksa lagi nanti.';

  @override
  String get limited_memory_weaving => 'Merangkai memori istimewamu…';

  @override
  String limited_memory_count(int count) {
    return 'Kenangan eksklusif terkoleksi: $count';
  }

  @override
  String get limited_memory_latest => 'Lihat memori terbaru';

  @override
  String get limited_memory_all_collection => 'Lihat semua koleksi';

  @override
  String get limited_memory_pending =>
      'Memori sedang diproses di akunmu. Periksa nanti. Jangan bayar dua kali.';

  @override
  String get limited_memory_refresh => 'Periksa status lagi';

  @override
  String get limited_memory_reference => 'Pilih gambar referensi karakter';

  @override
  String get limited_memory_no_image =>
      'Karakter ini belum memiliki gambar yang dapat digunakan.';

  @override
  String limited_memory_cost(int cost) {
    return 'Per pembuatan: $cost bunga';
  }

  @override
  String limited_memory_generate_again_cost(int cost) {
    return 'Buat lagi · $cost bunga';
  }

  @override
  String limited_memory_generate_cost(int cost) {
    return 'Buat kenangan eksklusif · $cost bunga';
  }

  @override
  String get limited_memory_regenerate_note =>
      'Buat lagi selama acara atau hapus kartu yang tidak diinginkan dari koleksi.';

  @override
  String get limited_memory_unavailable =>
      'Pembuatan belum tersedia untuk acara atau bab ini. Koleksi lama tetap bisa dilihat.';

  @override
  String get limited_memory_image_retry =>
      'Gambar belum tersedia. Coba lagi dari koleksi.';

  @override
  String get limited_memory_saved => 'Disimpan permanen di arsip Shiguang';

  @override
  String get limited_memory_view_collection => 'Lihat koleksi';

  @override
  String get limited_memory_delete_title => 'Hapus kenangan eksklusif?';

  @override
  String get limited_memory_delete_notice =>
      'Penghapusan permanen dan bunga yang digunakan tidak dikembalikan. Kamu bisa membayar untuk membuat lagi selama acara. Koleksi lain tidak terpengaruh.';

  @override
  String get limited_memory_delete => 'Hapus kenangan eksklusif';

  @override
  String get role_agreement_call_loading => 'Panggilan karakter · Memuat…';

  @override
  String get role_agreement_call_decline => 'Tolak';

  @override
  String get role_agreement_call_answer => 'Jawab';

  @override
  String get role_agreement_call_connecting => 'Menghubungkan…';

  @override
  String get role_agreement_call_title => 'Janji Shiguang · Panggilan karakter';

  @override
  String get role_agreement_call_ringing => 'Sedang meneleponmu…';

  @override
  String get role_agreement_call_cost => '20 bunga dipotong saat tersambung';

  @override
  String role_agreement_call_decline_error(String error) {
    return 'Gagal menolak: $error';
  }

  @override
  String role_agreement_call_answer_error(String error) {
    return 'Gagal menjawab: $error';
  }

  @override
  String role_agreement_call_open_error(String error) {
    return 'Panggilan terjadwal tidak dapat dibuka: $error';
  }

  @override
  String get role_agreement_call_missing =>
      'Panggilan terjadwal tidak ditemukan. Buat ulang janji.';

  @override
  String get role_agreement_call_unavailable =>
      'Belum bisa menjawab. Coba lagi nanti.';

  @override
  String get role_agreement_call_already_answered =>
      'Panggilan ini sudah dijawab.';

  @override
  String get role_agreement_call_closed => 'Layar panggilan ditutup';

  @override
  String get role_agreement_missing => 'Janji karakter tidak ditemukan';

  @override
  String get role_agreement_call_ended_or_early =>
      'Panggilan terjadwal berakhir atau belum waktunya';

  @override
  String get role_agreement_call_character_missing =>
      'Karakter penelepon tidak ditemukan';

  @override
  String get role_agreement_modify_confirm => 'Ubah janji Shiguang?';

  @override
  String role_agreement_original_time(String time) {
    return 'Semula: $time';
  }

  @override
  String role_agreement_new_time(String time) {
    return 'Ubah ke: $time';
  }

  @override
  String get role_agreement_keep_call => 'Pertahankan metode panggilan awal';

  @override
  String get role_agreement_keep_notification =>
      'Pertahankan pengingat pesan gratis awal';

  @override
  String get role_agreement_modify_note =>
      'Sebelum konfirmasi, janji awal tidak berubah dan panggilan kedua tidak dibuat.';

  @override
  String get role_agreement_keep_original => 'Pertahankan janji awal';

  @override
  String get role_agreement_future_time =>
      'Pilih waktu janji di masa mendatang';

  @override
  String role_agreement_modify_error(String error) {
    return 'Gagal mengubah. Janji awal tetap: $error';
  }

  @override
  String get role_agreement_updating => 'Memperbarui…';

  @override
  String get role_agreement_create => 'Buat janji Shiguang?';

  @override
  String get role_agreement_confirm_datetime => 'Konfirmasi tanggal dan waktu';

  @override
  String get role_agreement_free_notification =>
      'Pengingat pesan karakter (gratis)';

  @override
  String get role_agreement_paid_call =>
      'Panggilan karakter (20 bunga saat dijawab)';

  @override
  String get role_agreement_schedule_note =>
      'Notifikasi dijadwalkan setelah konfirmasi. Panggilan hanya memotong 20 bunga setelah kamu mengonfirmasi jawaban.';

  @override
  String role_agreement_save_error(String error) {
    return 'Gagal menyimpan janji: $error';
  }

  @override
  String get role_agreement_confirm => 'Konfirmasi janji';

  @override
  String get role_agreement_modified =>
      'Janji diperbarui. Tidak ada pengingat pada waktu awal.';

  @override
  String get role_agreement_created =>
      'Janji dibuat! Lihat Janji Karakter di memo karakter.';

  @override
  String get role_agreement_dnd_on => 'Jangan ganggu aktif (23:00–08:00)';

  @override
  String get role_agreement_dnd_settings => 'Pengaturan jangan ganggu';

  @override
  String get role_agreement_dnd_title => 'Jangan ganggu untuk janji';

  @override
  String get role_agreement_dnd_disable_note =>
      'Jangan ganggu aktif 23:00–08:00. Janji pada waktu itu tidak mengirim pengingat atau panggilan dan tidak diulang nanti. Nonaktifkan?';

  @override
  String get role_agreement_dnd_enable_note =>
      'Aktifkan jangan ganggu 23:00–08:00? Janji akan ditandai tidak terkirim dan panggilan tidak diulang.';

  @override
  String get role_agreement_dnd_disable => 'Nonaktifkan jangan ganggu';

  @override
  String get role_agreement_dnd_enable => 'Aktifkan jangan ganggu';

  @override
  String role_agreement_dnd_error(String error) {
    return 'Gagal mengatur jangan ganggu: $error';
  }

  @override
  String get role_agreement_cancel_title => 'Batalkan janji karakter?';

  @override
  String get role_agreement_cancel_note =>
      'Setelah dibatalkan, janji tidak akan dilaksanakan.';

  @override
  String get role_agreement_confirm_cancel => 'Konfirmasi pembatalan';

  @override
  String get role_agreement_cancelled => 'Janji karakter dibatalkan';

  @override
  String get role_agreement_cannot_edit =>
      'Janji sudah dimulai atau tidak dapat diubah';

  @override
  String get role_agreement_chat_missing => 'Info chat janji tidak ditemukan';

  @override
  String get role_agreement_edit => 'Ubah janji karakter';

  @override
  String get role_agreement_edit_datetime =>
      'Ketuk untuk mengubah tanggal dan waktu';

  @override
  String get role_agreement_keep_time => 'Pertahankan waktu awal';

  @override
  String get role_agreement_time_updated => 'Waktu janji diperbarui';

  @override
  String get role_agreement_delete_title => 'Hapus janji karakter?';

  @override
  String get role_agreement_delete_note =>
      'Pengingat yang belum terkirim juga dibatalkan. Penghapusan tidak dapat dibatalkan.';

  @override
  String get role_agreement_deleted => 'Janji karakter dihapus';

  @override
  String get role_agreement_sign_in => 'Masuk untuk melihat janji karakter';

  @override
  String role_agreement_load_error(String error) {
    return 'Gagal memuat janji: $error';
  }

  @override
  String get role_agreement_empty => 'Belum ada janji karakter';

  @override
  String get role_agreement_empty_note =>
      'Atur dan konfirmasi waktu pengingat di obrolan santai karakter. Janji akan muncul di sini.';

  @override
  String get role_agreement_incoming => 'Panggilan karakter';

  @override
  String get role_agreement_reminder => 'Pengingat pesan';

  @override
  String get role_agreement_no_content => 'Tidak ada isi janji';

  @override
  String get role_agreement_charge_note =>
      'Konfirmasi potongan 20 bunga sebelum menjawab; tidak dipotong jika tidak dijawab.';

  @override
  String get role_agreement_time_pending => 'Waktu menunggu konfirmasi';

  @override
  String get role_agreement_status_scheduled => 'Dijadwalkan';

  @override
  String get role_agreement_status_pending => 'Pengingat menunggu aktivasi';

  @override
  String get role_agreement_status_missed => 'Tidak dijawab';

  @override
  String get role_agreement_status_ringing => 'Menunggu jawaban';

  @override
  String get role_agreement_status_accepted => 'Sedang menelepon';

  @override
  String get role_agreement_status_refunded =>
      'Koneksi gagal (bunga dikembalikan)';

  @override
  String get role_agreement_status_delivery_failed =>
      'Notifikasi gagal dikirim';

  @override
  String get role_agreement_status_dnd => 'Tidak dikirim saat jangan ganggu';

  @override
  String role_agreement_status_unknown(String status) {
    return 'Status: $status';
  }

  @override
  String get role_agreement_status_completed => 'Selesai';

  @override
  String get role_agreement_status_cancelled => 'Dibatalkan';

  @override
  String get ui_sign_in_again => 'Masuk kembali dan coba lagi.';

  @override
  String world_regenerate_insufficient(int price) {
    return 'Bunga tidak cukup. Regenerasi membutuhkan $price bunga.';
  }

  @override
  String world_regenerate_paid_confirm(int price) {
    return '3 regenerasi gratis hari ini habis. Mode balasan awal dikenai $price bunga. Lanjutkan?';
  }

  @override
  String world_mode_cost_success(int price) {
    return '$price bunga per balasan berhasil';
  }

  @override
  String get world_photo_unavailable =>
      'AI dunia belum mendukung unggahan atau pengenalan foto. Foto tidak dikirim dan bunga tidak dipotong sampai API media siap.';

  @override
  String world_character_state(String name) {
    return '$name · Status karakter';
  }

  @override
  String world_delete_segment_confirm(String speaker) {
    return 'Hapus hanya bagian “$speaker” ini? Karakter lain dan narasi tetap ada. Tidak dapat dibatalkan.';
  }

  @override
  String world_delete_selected_confirm(int count) {
    return 'Hapus $count bagian dialog terpilih? Karakter dan narasi yang tidak dipilih tetap ada. Tidak dapat dibatalkan.';
  }

  @override
  String world_screenshot_title(String name) {
    return 'Momen istimewa bersama $name';
  }

  @override
  String world_selected_count(int count) {
    return '$count bagian dipilih (ketuk untuk menambah)';
  }

  @override
  String get world_regenerate_tooltip =>
      'Regenerasi (3 kali gratis per hari, lalu sesuai mode)';

  @override
  String get world_continue_tooltip =>
      'Lanjutkan balasan (biaya sesuai mode saat ini)';

  @override
  String world_retry_after_back(String error) {
    return '$error\nKembali dan coba lagi.';
  }

  @override
  String get world_brand_footer => 'Lianlian Shiguang · Dunia Terbuka';

  @override
  String get activity_daily_checkin => 'Check-in acara harian';

  @override
  String get activity_daily_note =>
      'Check-in setiap hari untuk hadiah acara (reset pukul 00:00 waktu Taiwan).';

  @override
  String activity_checkin_success(int amount, String reward) {
    return 'Check-in berhasil! Mendapat $amount $reward!';
  }

  @override
  String get activity_checkin_failed => 'Check-in gagal. Coba lagi nanti.';

  @override
  String get activity_checkin_closed => 'Check-in acara belum tersedia';

  @override
  String get activity_checkin_login =>
      'Masuk untuk mengambil hadiah check-in acara';

  @override
  String get activity_checkin_load_failed => 'Gagal memuat riwayat check-in';

  @override
  String activity_today_reward(String reward) {
    return 'Hadiah hari ini: $reward';
  }

  @override
  String activity_checkin_days(int days) {
    return 'Total hari check-in acara: $days';
  }

  @override
  String get activity_checkin_claim => 'Ambil hadiah check-in hari ini';

  @override
  String get creator_monthly_combined_note =>
      'Publikasikan total 3 karakter atau dunia untuk mengambil 300 bunga.';

  @override
  String creator_monthly_breakdown(int characters, int worlds) {
    return 'Karakter publik: $characters · Dunia publik: $worlds';
  }

  @override
  String creator_monthly_progress(int count) {
    return 'Karya publik bulan ini: $count / 3';
  }

  @override
  String get creator_monthly_claim => 'Ambil 300 bunga';

  @override
  String get creator_monthly_count_rule =>
      'Karakter dan dunia publik dihitung bersama. Tiap karya dihitung sekali; karya pribadi atau belum dipublikasikan tidak dihitung.';

  @override
  String get creator_monthly_verify_note =>
      'Setelah menyelesaikan 3 karya publik, ambil 300 bunga; status klaim diverifikasi server.';

  @override
  String get role_agreement_tab_memo => 'Catatan saya';

  @override
  String get role_agreement_tab_appointments => 'Janji karakter';

  @override
  String get role_agreement_notice_call =>
      'Janji Shiguang · Panggilan karakter';

  @override
  String get role_agreement_notice_reminder => 'Pengingat janji Shiguang';

  @override
  String get role_agreement_notice_due => 'Waktunya menepati janji';

  @override
  String get role_agreement_notice_view_call => 'Lihat panggilan';

  @override
  String get role_agreement_notice_view_reminder => 'Lihat pengingat';

  @override
  String creator_monthly_remaining(int count) {
    return 'Kurang $count karya publik';
  }

  @override
  String get limited_memory_character_partial_failure =>
      'Sebagian karakter gagal dimuat. Tarik ke bawah untuk menyegarkan.';

  @override
  String get limited_memory_character_prompt =>
      'Pilih karakter yang pernah diajak mengobrol untuk membuat memori acara.';

  @override
  String limited_memory_character_searching(int checked, int total) {
    return 'Mencari karakter yang pernah diajak mengobrol… $checked / $total';
  }

  @override
  String get limited_memory_character_public_chatted =>
      'Karakter publik yang pernah diajak mengobrol';

  @override
  String get limited_memory_character_chat_first =>
      'Obrol dulu dengan karakter favoritmu, lalu buat kenangan eksklusif.';

  @override
  String get limited_memory_character_chatted =>
      'Karakter yang pernah diajak mengobrol';

  @override
  String get social_promotion_invite_title =>
      'Selamat, karya Anda telah dipublikasikan!';

  @override
  String get social_promotion_invite_body =>
      'Ingin lebih banyak pemain mengenal karya Anda? Kami siap mempromosikannya secara gratis!';

  @override
  String get social_promotion_invite_later => 'Nanti saja';

  @override
  String get social_promotion_invite_accept => 'Ajukan promosi';

  @override
  String get social_promotion_unsupported_format =>
      'Format tidak didukung. Pilih JPG, PNG, WEBP, MP4 atau MOV.';

  @override
  String get social_promotion_media_limit =>
      'Gambar: maks. 10 MB; video: maks. 50 MB.';

  @override
  String get social_promotion_media_size_invalid =>
      'Ukuran berkas di luar batas.';

  @override
  String get social_promotion_incomplete =>
      'Lengkapi teks, media, nama dan ID kreator, serta centang persetujuan.';

  @override
  String get social_promotion_submitted =>
      'Permohonan promosi telah dikirim. Terima kasih atas karya Anda!';

  @override
  String get social_promotion_title => 'Program promosi resmi';

  @override
  String get social_promotion_hero_title =>
      'Biarkan lebih banyak orang menemukan karya Anda';

  @override
  String get social_promotion_hero_subtitle =>
      'Setiap karya layak dilihat lebih banyak orang.';

  @override
  String get social_promotion_intro =>
      'Terima kasih telah menciptakan kisah unik di Lianlian Shiguang! Untuk promosi resmi gratis, kirim teks dan satu berkas media. Nama dan ID kreator Anda akan otomatis ditambahkan di akhir.';

  @override
  String get social_promotion_no_works =>
      'Belum ada karya publik yang memenuhi syarat. Publikasikan karakter atau dunia terlebih dahulu.';

  @override
  String get social_promotion_work => 'Karya yang dipromosikan';

  @override
  String get social_promotion_world => 'Dunia';

  @override
  String get social_promotion_published => 'Promosi selesai';

  @override
  String get social_promotion_pending => 'Terkirim · Menunggu peninjauan';

  @override
  String get social_promotion_return_reason => 'Alasan pengembalian: ';

  @override
  String get social_promotion_incomplete_previous =>
      'Pengajuan sebelumnya belum selesai. Pilih kembali media lalu kirim.';

  @override
  String get social_promotion_caption => 'Teks promosi';

  @override
  String get social_promotion_caption_hint =>
      'Perkenalkan karakter atau dunia Anda kepada pemain.';

  @override
  String get social_promotion_not_set => 'Belum diatur';

  @override
  String get social_promotion_creator_id => 'ID kreator';

  @override
  String get social_promotion_appended =>
      'Otomatis ditambahkan di akhir teks, tidak perlu mengetik ulang.';

  @override
  String get social_promotion_identity_required =>
      'Atur nama panggilan dan ID pemain terlebih dahulu di profil.';

  @override
  String get social_promotion_media => 'Media promosi';

  @override
  String get social_promotion_video => 'Video';

  @override
  String get social_promotion_image => 'Gambar';

  @override
  String get social_promotion_preview => 'Pratinjau media';

  @override
  String get social_promotion_preview_unavailable =>
      'Perangkat ini tidak dapat menampilkan pratinjau, tetapi berkas asli tetap dapat diunggah.';

  @override
  String get social_promotion_preview_original => 'Pratinjau berkas asli';

  @override
  String get social_promotion_upload => 'Unggah satu gambar atau video';

  @override
  String get social_promotion_replace => 'Ganti media';

  @override
  String get social_promotion_format_limits =>
      'JPG / PNG / WEBP: 10 MB · MP4 / MOV: 50 MB';

  @override
  String get social_promotion_media_use => 'Cara kami menggunakan media Anda';

  @override
  String get social_promotion_images_use =>
      'Gambar: kami akan menambahkan judul Lianlian Shiguang, pengumuman karakter atau dunia baru, dan nama kreator Anda.';

  @override
  String get social_promotion_videos_use =>
      'Video: karya asli dipertahankan tanpa perubahan. Media akan digunakan untuk promosi di Instagram dan Threads resmi.';

  @override
  String get social_promotion_consent =>
      'Saya mengonfirmasi memiliki hak penggunaan media dan menyetujui penggunaan teks serta media yang dikirim untuk promosi media sosial resmi sebagaimana dijelaskan di atas.';

  @override
  String get social_promotion_sending =>
      'Mengirim… Jangan tinggalkan halaman ini';

  @override
  String get social_promotion_submit => 'Kirim permohonan promosi';

  @override
  String get social_promotion_footer =>
      'Gratis · Sukarela · Dipublikasikan setelah peninjauan resmi';

  @override
  String get social_promotion_studio_entry => 'Ajukan promosi resmi gratis';

  @override
  String social_promotion_load_failed(String error) {
    return 'Gagal memuat karya: $error';
  }

  @override
  String social_promotion_status_failed(String error) {
    return 'Gagal memuat status pengajuan: $error';
  }

  @override
  String social_promotion_select_failed(String error) {
    return 'Gagal memilih media: $error';
  }

  @override
  String social_promotion_submit_failed(String error) {
    return 'Pengajuan gagal: $error';
  }

  @override
  String get social_promotion_file_type => 'Gambar / video';

  @override
  String get world_secret_required_field => 'Kolom ini wajib diisi';

  @override
  String get world_secret_editor_explanation =>
      'Tulis isi bab rahasia. AI terlebih dahulu mencocokkannya dengan kejadian yang benar-benar terjadi dalam cerita. Anda dapat menambahkan syarat pembukaan cadangan yang diperiksa jika isi belum memenuhi kriteria. Keduanya memerlukan bukti nyata dari cerita.';

  @override
  String get world_secret_backup_condition =>
      'Syarat pembukaan cadangan (opsional)';

  @override
  String get world_secret_condition_hint =>
      'Terbuka hanya jika syarat benar-benar terpenuhi dalam cerita; angka atau kata kunci saja tidak cukup.';

  @override
  String get world_secret_locked_toast => 'Cerita belum terbuka';

  @override
  String get world_secret_untitled => 'Bab tanpa judul';

  @override
  String world_secret_chapter_label(String number, String title) {
    return 'Bab $number · $title';
  }

  @override
  String world_secret_unlock_count(int unlocked, int total) {
    return 'Terbuka: $unlocked / $total';
  }

  @override
  String get call_realtime_status => 'Panggilan langsung berlangsung';

  @override
  String call_realtime_speaking(String name) {
    return '$name sedang berbicara';
  }

  @override
  String call_realtime_unavailable(String name) {
    return '$name belum bisa menjawab panggilan.';
  }

  @override
  String get role_agreement_no_reschedule_target =>
      'Tidak ada janji mendatang untuk diubah. Buat janji terlebih dahulu.';

  @override
  String get role_agreement_multiple_reschedule_targets =>
      'Ada beberapa janji. Pilih janji yang ingin diubah dari daftar.';

  @override
  String get role_agreement_reschedule_time_unknown =>
      'Waktu baru tidak dapat ditentukan otomatis. Pilih tanggal dan waktu di dialog berikutnya.';

  @override
  String get role_agreement_lookup_failed =>
      'Gagal memuat janji. Coba lagi nanti.';

  @override
  String get mail_reward_limited_frame => 'Bingkai avatar eksklusif';

  @override
  String get mail_reward_limited_sticker => 'Stiker eksklusif';

  @override
  String get character_public_intro_description =>
      'Ditampilkan pada kartu profil publik karakter. Tulis pengenalan untuk pemain.';

  @override
  String get character_public_intro_hint =>
      'Perkenalkan latar belakang, kisah karakter, dan informasi untuk pemain…';

  @override
  String get desktop_chat_select_room => 'Pilih ruang obrolan!';

  @override
  String get world_new_story_failed =>
      'Tidak dapat memulai cerita baru. Coba lagi.';

  @override
  String creator_support_case_load_error(String error) {
    return 'Gagal memuat kasus bantuan kreator: $error';
  }

  @override
  String get legal_web_document_hint =>
      'Buka dokumen resmi di tab baru untuk membacanya secara lengkap.';

  @override
  String get legal_web_open_document => 'Buka dokumen resmi';

  @override
  String get sharedWorkUnavailable =>
      'Karya tidak dapat dibuka. Karya mungkin tidak lagi dipublikasikan atau terjadi masalah jaringan.';

  @override
  String get sharedWorkCopyLink => 'Salin tautan';

  @override
  String get sharedWorkCopied => 'Tautan karya disalin';

  @override
  String get sharedWorkCopyFailed => 'Tidak dapat menyalin tautan';

  @override
  String get sharedWorkSignIn => 'Masuk untuk memulai ceritamu!';

  @override
  String get sharedWorkEnterWorld => 'Masuk ke dunia';

  @override
  String get statusMasterLabelText => 'Aktifkan bilah status';

  @override
  String get statusMasterDescriptionText =>
      'Termasuk bilah status khusus kreator. Cerita tetap berlanjut meski bilah disembunyikan.';

  @override
  String get worldModeSyncFailed =>
      'Mode tersimpan di perangkat ini, tetapi sinkronisasi antarperangkat gagal. Sambungkan kembali dan pilih ulang.';

  @override
  String get worldReplyUnconfirmed => 'Balasan ini belum dikonfirmasi.';

  @override
  String get worldReplyRetrySame =>
      'Balasan baru belum dikonfirmasi. Coba lagi permintaan yang sama agar Bunga tidak terpotong dua kali.';

  @override
  String get worldRoomMismatch =>
      'Data ruang tidak cocok. Pemuatan dihentikan agar cerita lain tidak ditampilkan. Coba lagi nanti.';

  @override
  String get worldResetWait =>
      'Tunggu balasan saat ini selesai sebelum mereset memori.';

  @override
  String get worldResetFailed => 'Gagal mereset memori. Coba lagi nanti.';

  @override
  String get worldStatusSaveFailed =>
      'Gagal menyimpan pengaturan bilah status. Coba lagi nanti.';

  @override
  String get worldProfileSynced =>
      'Profil duniamu telah disinkronkan dan akan digunakan dalam percakapan AI berikutnya.';

  @override
  String get sharedWorkStoryBegins => 'Ceritamu dimulai di sini.';

  @override
  String get sharedWorkOpenApp => 'Buka aplikasi Lianlian Shiguang';

  @override
  String get sharedWorkAndroidHint =>
      'Buka karya di aplikasi yang sudah terpasang, atau instal dari Google Play.';

  @override
  String get sharedWorkGooglePlay => 'Buka Google Play';

  @override
  String get sharedWorkDownloadApp => 'Unduh aplikasi Lianlian Shiguang';

  @override
  String get sharedWorkReadFailed =>
      'Karya tidak dapat dimuat saat ini. Coba lagi nanti.';

  @override
  String get memoryRoomNotCreated =>
      'Ruang obrolan belum dibuat. Ingatan tidak dapat dimuat.';

  @override
  String get memoryRoomOwnerMismatch =>
      'Ruang obrolan tidak cocok dengan pemain atau karakter saat ini. Ingatan tidak dapat dimuat.';

  @override
  String get memoryProfileSyncing =>
      'Profil Shiguang sedang disinkronkan. Kembali ke ruang obrolan, lalu buka halaman ini lagi.';

  @override
  String get memoryProfileNotBound =>
      'Belum ada Profil Shiguang yang ditautkan ke ruang obrolan ini. Cakupan ingatan tidak dapat diverifikasi.';

  @override
  String get memoryProfileUnverified =>
      'Profil Shiguang saat ini tidak dapat diverifikasi. Kembali ke ruang obrolan dan pilih lagi.';

  @override
  String worldFeaturePreviewNotice(String feature) {
    return '$feature belum terhubung ke backend. Ini adalah pratinjau antarmuka obrolan.';
  }

  @override
  String get worldSceneSendDraftFirst =>
      'Kirim pesan yang sedang diketik sebelum memulai adegan.';

  @override
  String worldDialogueSegmentsDeleted(int count) {
    return '$count segmen dialog telah dihapus.';
  }

  @override
  String worldScreenshotContinued(String name) {
    return '$name (lanjutan)';
  }

  @override
  String get worldScreenshotNoDialogue =>
      'Tidak ada dialog yang dapat diekspor.';

  @override
  String get worldScreenshotTooLong =>
      'Dialog yang dipilih terlalu panjang. Pilih lebih sedikit segmen, lalu coba tangkap layar lagi.';

  @override
  String get worldScreenshotEncodeFailed =>
      'Gagal mengodekan tangkapan layar panjang.';

  @override
  String worldScreenshotShareFailed(String error) {
    return 'Gagal membagikan tangkapan layar: $error';
  }

  @override
  String get creator_unique_players_v1 => 'Pemain unik';

  @override
  String get creator_unique_players_scope_v1 =>
      'Menghitung akun berbeda dengan chat berhasil sejak pelacakan dimulai, tidak termasuk kreator dan data sebelumnya.';

  @override
  String get creator_scene_background_label => 'Latar cerita (opsional)';

  @override
  String get creator_scene_background_hint =>
      'Jelaskan alur waktu, kisah sebelumnya, peristiwa, hubungan dan petunjuk adegan ini.';

  @override
  String get creator_scene_background_note =>
      'Diedit kreator dan digunakan AI, tidak ditampilkan langsung ke pemain. Cerita dapat mengungkap detail; jangan masukkan data pribadi asli atau informasi rahasia.';

  @override
  String get creator_scene_background_retry => 'Gagal memuat latar. Coba lagi.';

  @override
  String get creator_scene_background_too_long => 'Maksimal 6.000 karakter.';

  @override
  String get shiguang_guide_title => 'Panduan Shiguang';

  @override
  String get shiguang_guide_view => 'Lihat panduan';

  @override
  String get shiguang_guide_skip => 'Lewati';

  @override
  String get shiguang_guide_back => 'Kembali';

  @override
  String get shiguang_guide_next => 'Berikutnya';

  @override
  String get shiguang_guide_done => 'Selesai';

  @override
  String get shiguang_guide_library_intro =>
      'Pilih fitur untuk melihat kembali panduannya tanpa menghapus progres.';

  @override
  String shiguang_guide_step_count(int count) {
    return '$count langkah';
  }

  @override
  String get shiguang_guide_notice_title => 'Panduan Shiguang telah hadir!';

  @override
  String get shiguang_guide_notice_body =>
      'Lihat panduan setiap fitur kapan saja melalui Pengaturan.';

  @override
  String get shiguang_guide_notice_dismiss => 'Mengerti';

  @override
  String get shiguang_guide_notice_open => 'Buka panduan';

  @override
  String get shiguang_guide_topic_home => 'Beranda dan penjelajahan';

  @override
  String get shiguang_guide_topic_chat => 'Chat karakter';

  @override
  String get shiguang_guide_topic_chatSettings => 'Pengaturan chat dan memori';

  @override
  String get shiguang_guide_topic_world => 'Dunia terbuka';

  @override
  String get shiguang_guide_topic_agreement => 'Janji Shiguang';

  @override
  String get shiguang_guide_topic_affection => 'Afeksi';

  @override
  String get shiguang_guide_topic_moments => 'Dinding momen';

  @override
  String get shiguang_guide_topic_event => 'Acara';

  @override
  String get shiguang_guide_topic_shop => 'Toko acara';

  @override
  String get shiguang_guide_topic_character => 'Pembuatan karakter';

  @override
  String get shiguang_guide_topic_worldCreate => 'Pembuatan dunia';

  @override
  String get shiguang_guide_topic_profile => 'Profil dan koleksi';

  @override
  String get shiguang_guide_step_1_title => 'Temukan karakter favorit';

  @override
  String get shiguang_guide_step_1_body =>
      'Jelajahi Rekomendasi dan Pertemuan, cari atau simpan karya. Dunia terbuka memiliki latar dan tokohnya sendiri.';

  @override
  String get shiguang_guide_step_2_title => 'Bunga harian dan pemberitahuan';

  @override
  String get shiguang_guide_step_2_body =>
      'Periksa tugas harian, hadiah login dan kotak surat. Acara dan pengumuman dapat berisi kabar terbatas waktu.';

  @override
  String get shiguang_guide_step_3_title => 'Ganti mode chat';

  @override
  String get shiguang_guide_step_3_body =>
      'Ketuk panah di samping mode untuk beralih Obrolan, Cerita, Imersif dan Resonansi. Lihat biaya bunga di menu.';

  @override
  String get shiguang_guide_step_4_title => 'Buat ulang atau lanjutkan';

  @override
  String get shiguang_guide_step_4_body =>
      'Buat ulang menulis kembali balasan AI terakhir; Lanjutkan meneruskan cerita. Periksa biaya dan jatah gratis sebelum memilih.';

  @override
  String get shiguang_guide_step_5_title => 'Kelola pesan';

  @override
  String get shiguang_guide_step_5_body =>
      'Tekan lama pesan atau gunakan menu web untuk mengedit, menghapus atau membagikan. Penghapusan dapat memengaruhi cerita.';

  @override
  String get shiguang_guide_step_6_title => 'Alat chat lainnya';

  @override
  String get shiguang_guide_step_6_body =>
      'Menu kanan atas dan kotak alat input memuat riwayat, memori, persona dan status. Panduan bisa dilihat kembali dari Pengaturan.';

  @override
  String get shiguang_guide_step_7_title => 'Persona Anda';

  @override
  String get shiguang_guide_step_7_body =>
      'Pilih persona pada alat chat untuk menentukan nama, identitas dan detail. Pengaturan setiap ruang dapat berbeda.';

  @override
  String get shiguang_guide_step_8_title => 'Status dan memori';

  @override
  String get shiguang_guide_step_8_body =>
      'Aktifkan kolom status pemain yang diinginkan. Status kreator bergantung pada karya. Memori dan ringkasan menjaga kesinambungan, tetapi AI masih bisa keliru.';

  @override
  String get shiguang_guide_step_9_title => 'Empat mode dunia';

  @override
  String get shiguang_guide_step_9_body =>
      'Gunakan panah atas untuk memilih Cerita, Imersif, Resonansi atau Interaksi. Periksa biaya di menu.';

  @override
  String get shiguang_guide_step_10_title => 'Berinteraksi dengan tokoh';

  @override
  String get shiguang_guide_step_10_body =>
      'Berinteraksilah dengan tokoh utama dan NPC sesuai aturan dunia. Sebutkan lawan bicara dan tujuan agar cerita tetap berkesinambungan.';

  @override
  String get shiguang_guide_step_11_title => 'Waktu cerita dan status';

  @override
  String get shiguang_guide_step_11_body =>
      'Gunakan keterangan waktu jelas seperti “keesokan paginya”. Kreator dapat menentukan status; laporkan ketidaksesuaian beserta konteks.';

  @override
  String get shiguang_guide_step_12_title => 'Memori dan chat dunia';

  @override
  String get shiguang_guide_step_12_body =>
      'Menu kanan atas berisi ringkasan, hubungan tokoh, memori dan riwayat. Buat ulang dan Lanjutkan ada di dekat input.';

  @override
  String get shiguang_guide_step_13_title => 'Janji Shiguang';

  @override
  String get shiguang_guide_step_13_body =>
      'Pada karakter dan mode yang mendukung, jadwalkan panggilan atau permintaan sehari-hari. Konfirmasi waktu dan detail di layar.';

  @override
  String get shiguang_guide_step_14_title => 'Panggilan dan notifikasi';

  @override
  String get shiguang_guide_step_14_body =>
      'Periksa izin notifikasi dan panggilan. Ketersediaan bergantung pada perangkat, sistem dan karakter. Lihat riwayat panggilan tak terjawab.';

  @override
  String get shiguang_guide_step_15_title => 'Afeksi dan hadiah eksklusif';

  @override
  String get shiguang_guide_step_15_body =>
      'Lihat afeksi di bagian atas chat. Interaksi dan pengaturan karya dapat membuka gambar eksklusif melalui menu karakter.';

  @override
  String get shiguang_guide_step_16_title => 'Dinding momen';

  @override
  String get shiguang_guide_step_16_body =>
      'Jelajahi percakapan publik dan kiriman karakter, cari, simpan dan berinteraksi dengan opsi yang tersedia.';

  @override
  String get shiguang_guide_step_17_title => 'Periksa sebelum berbagi';

  @override
  String get shiguang_guide_step_17_body =>
      'Periksa pesan yang dipilih dan cakupan publikasi. Jangan bagikan data pribadi atau pesan yang ingin dirahasiakan.';

  @override
  String get shiguang_guide_step_18_title => 'Periode acara';

  @override
  String get shiguang_guide_step_18_body =>
      'Periksa periode dan aturan. Batas tugas dan penukaran bisa berbeda; ikuti pengumuman acara.';

  @override
  String get shiguang_guide_step_19_title => 'Check-in dan tugas';

  @override
  String get shiguang_guide_step_19_body =>
      'Jika check-in atau tugas tersedia, penuhi syarat dan klaim hadiah. Reset dan tindakan yang dihitung mengikuti aturan acara.';

  @override
  String get shiguang_guide_step_20_title => 'Mata uang dan toko acara';

  @override
  String get shiguang_guide_step_20_body =>
      'Mata uang acara dapat berbeda dari bunga biasa. Jika toko tersedia, periksa harga dan batas penukaran.';

  @override
  String get shiguang_guide_step_21_title => 'Tukar item eksklusif';

  @override
  String get shiguang_guide_step_21_body =>
      'Periksa saldo, harga, batas dan tenggat penukaran sebelum konfirmasi. Cara penggunaan bergantung pada jenis item.';

  @override
  String get shiguang_guide_step_22_title => 'Buat karakter';

  @override
  String get shiguang_guide_step_22_body =>
      'Tentukan profil, kepribadian, latar belakang, pembuka dan kalimat pertama. Detail jelas membantu menjaga konsistensi.';

  @override
  String get shiguang_guide_step_23_title => 'Format balasan khusus';

  @override
  String get shiguang_guide_step_23_body =>
      'Tentukan kolom status tetap dan syarat tampil. Pikiran beberapa tokoh bisa ditulis satu baris per tokoh atau dengan format sendiri.';

  @override
  String get shiguang_guide_step_24_title => 'Uji sebelum terbit';

  @override
  String get shiguang_guide_step_24_body =>
      'Gunakan chat uji untuk memeriksa gaya dan pengaturan, lalu simpan atau terbitkan. Terbitkan hanya karya asli dan aset yang berhak Anda gunakan.';

  @override
  String get shiguang_guide_step_25_title => 'Tentukan aturan dunia';

  @override
  String get shiguang_guide_step_25_body =>
      'Jelaskan zaman, aturan dan latar cerita. Pengenalan publik dan pengaturan lengkap memiliki tujuan berbeda.';

  @override
  String get shiguang_guide_step_26_title => 'Tokoh dan NPC';

  @override
  String get shiguang_guide_step_26_body =>
      'Buat tokoh utama dan NPC di tab karakter. Nyatakan nama, kepribadian dan hubungan agar tidak tertukar.';

  @override
  String get shiguang_guide_step_27_title => 'Cerita, rahasia dan status';

  @override
  String get shiguang_guide_step_27_body =>
      'Atur pembuka, kalimat pertama, status dan bab rahasia. Jangan masukkan rahasia bersyarat ke deskripsi publik. Periksa isi dan visibilitas sebelum terbit.';

  @override
  String get shiguang_guide_step_28_title => 'Dekorasi dan koleksi';

  @override
  String get shiguang_guide_step_28_body =>
      'Kelola profil, tema dan dekorasi yang dimiliki lewat profil dan pengaturan. Latar chat dan koleksi memiliki akses tersendiri.';

  @override
  String get shiguang_guide_step_29_title => 'Lihat ulang panduan';

  @override
  String get shiguang_guide_step_29_body =>
      'Pengaturan → Panduan Shiguang memungkinkan Anda melihat ulang panduan tanpa menghapus progres.';

  @override
  String get shiguang_guide_choose_chat =>
      'Pilih karakter dan buka obrolannya untuk melanjutkan panduan.';

  @override
  String get shiguang_guide_choose_world =>
      'Pilih dunia dan masuk ke ceritanya untuk melanjutkan panduan.';

  @override
  String get shiguang_guide_choose_event =>
      'Buka acara yang tersedia dari beranda. Jika belum ada, coba lagi saat acara dimulai.';
}
