import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/texts/common_texts.dart';
import '../../../controllers/ui/language_controller.dart';
import '../../../models/common/user_facing_error.dart';
import '../feedback/app_snack.dart';

/// Changes the app to the other language, named in that language; nothing where Arabic is switched off.
class LanguageButton extends ConsumerWidget {
  const LanguageButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(arabicOfferedProvider)) return const SizedBox.shrink();
    final other = ref.watch(languageProvider).other;
    return TextButton(
      onPressed: () async {
        final isSaved = await ref.read(languageProvider.notifier).choose(other);
        if (!isSaved && context.mounted) AppSnack.error(context, UserFacingError(CommonTexts.languageNotSaved));
      },
      child: Text(other.ownName, locale: Locale(other.code)),
    );
  }
}
