import 'package:flutter/material.dart';

import 'package:senseriduvarkagidi/l10n/generated/app_localizations.dart';

/// iOS'ta "Kaydet" sonrası gösterilir: görsel Fotoğraflar'a kaydedildi ve
/// duvar kağıdı Fotoğraflar > Paylaş > "Duvar Kağıdı Olarak Kullan" ile
/// yapılır. (iOS uygulamaların duvar kağıdını değiştirmesine izin vermez.)
class SavedToPhotosHowToDialog extends StatelessWidget {
  const SavedToPhotosHowToDialog({super.key});

  static Future<void> show(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (_) => const SavedToPhotosHowToDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return AlertDialog(
      icon: const Icon(Icons.check_circle_rounded,
          color: Colors.green, size: 40),
      title: Text(l10n.savedToPhotosTitle, textAlign: TextAlign.center),
      content: Text(l10n.savedToPhotosHowTo, textAlign: TextAlign.center),
      actions: [
        FilledButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.okAction),
        ),
      ],
    );
  }
}
