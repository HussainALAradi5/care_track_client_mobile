import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/texts/picker_texts.dart';
import '../../../constants/texts/profile_texts.dart';
import '../../../controllers/ui/picker_style_controller.dart';
import '../../../controllers/ui/theme_controller.dart';
import '../../common/display/section_card.dart';
import '../../common/pickers/picker_style_sheet.dart';
import '../../../constants/texts/common_texts.dart';
import '../../../controllers/ui/language_controller.dart';
import '../../common/buttons/language_button.dart';

/// Light or dark theme, the language and the person's Picker style.
class PreferencesSection extends ConsumerWidget {
  const PreferencesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final brightness = Theme.of(context).brightness;
    final chosen = ref.watch(chosenPickerStyleProvider);
    return SectionCard(
      title: ProfileTexts.preferencesTitle,
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(ProfileTexts.theme),
          subtitle: Text(ProfileTexts.themeHint),
          value: brightness == Brightness.dark,
          onChanged: (_) => ref.read(themeModeProvider.notifier).toggle(brightness),
        ),
        if (ref.watch(arabicOfferedProvider))
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(CommonTexts.language),
            subtitle: Text(CommonTexts.languageHint),
            trailing: const LanguageButton(),
          ),
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.event_rounded),
          title: Text(PickerTexts.pickerStyle),
          subtitle: Text(chosen == null ? PickerTexts.deviceDefault : PickerTexts.label(chosen)),
          trailing: const Icon(Icons.chevron_right_rounded),
          onTap: () => showPickerStyleSheet(context),
        ),
      ],
    );
  }
}
