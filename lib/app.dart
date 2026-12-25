import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'config/routes/app_router.dart';
import 'config/theme/app_theme.dart';
import 'constants/app_constants.dart';
import 'controllers/ui/theme_controller.dart';
import 'widgets/notifications/app_toast_host.dart';
import 'widgets/notifications/reminders/visit_alert_host.dart';
import 'controllers/ui/language_controller.dart';
import 'l10n/app_localizations.dart';
import 'widgets/layout/redraw_on_language.dart';

class CareTrackApp extends ConsumerWidget {
  const CareTrackApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final language = ref.watch(languageProvider);
    return MaterialApp.router(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      locale: Locale(language.code),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      theme: AppTheme.light(language),
      darkTheme: AppTheme.dark(language),
      themeMode: ref.watch(themeModeProvider),
      routerConfig: ref.watch(appRouterProvider),
      builder: (_, child) => RedrawOnLanguage(
        language: language,
        child: AppToastHost(child: VisitAlertHost(child: child!)),
      ),
    );
  }
}
