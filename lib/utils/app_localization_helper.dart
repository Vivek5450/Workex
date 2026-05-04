import 'package:flutter/widgets.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class LocalizationService {
  static late AppLocalizations _localizations;

  static void init(BuildContext context) {
    _localizations = AppLocalizations.of(context)!;
  }

  static AppLocalizations get strings => _localizations;
}
