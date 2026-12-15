import 'package:flutter/material.dart';

/// Recommended source dimensions, not a validation or forced crop constraint.
class CreationImageSizeHint extends StatelessWidget {
  const CreationImageSizeHint({super.key, required this.ratio, required this.pixels});
  final String ratio;
  final String pixels;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    const labels = <String, String>{
      'en': 'Recommended size', 'ar': 'الحجم الموصى به',
      'es': 'Tamaño recomendado', 'fr': 'Taille recommandée',
      'hi': 'अनुशंसित आकार', 'id': 'Ukuran yang disarankan',
      'ja': '推奨サイズ', 'ko': '권장 크기', 'ms': 'Saiz disyorkan',
      'pt': 'Tamanho recomendado', 'th': 'ขนาดที่แนะนำ',
      'vi': 'Kích thước đề xuất',
    };
    final simplified = locale.scriptCode == 'Hans' ||
        locale.countryCode == 'CN' || locale.countryCode == 'SG';
    final label = locale.languageCode == 'zh'
        ? (simplified ? '建议尺寸' : '建議尺寸')
        : (labels[locale.languageCode] ?? labels['en']!);
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Text('$label: $pixels px ($ratio)',
        style: theme.textTheme.bodySmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        )),
    );
  }
}
