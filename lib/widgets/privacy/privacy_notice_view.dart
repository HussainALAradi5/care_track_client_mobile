import 'package:flutter/material.dart';

import '../../constants/app_spacing.dart';
import '../../constants/texts/privacy_texts.dart';
import '../../models/privacy/privacy_notice.dart';
import '../../models/ui/filter_option.dart';
import '../common/inputs/filter_chips.dart';
import '../../l10n/texts.dart';
import '../../enums/ui/app_language.dart';

/// The privacy notice in English or Arabic, with who answers for the data in each Organization.
class PrivacyNoticeView extends StatefulWidget {
  const PrivacyNoticeView({super.key, required this.notices});

  /// One for each Organization, at least one; the words are the same in all of them.
  final List<PrivacyNotice> notices;

  @override
  State<PrivacyNoticeView> createState() => _PrivacyNoticeViewState();
}

class _PrivacyNoticeViewState extends State<PrivacyNoticeView> {
  late bool _isArabic = texts.localeName == AppLanguage.arabic.code;

  @override
  Widget build(BuildContext context) {
    final styles = Theme.of(context).textTheme;
    final strong = styles.titleSmall?.copyWith(fontWeight: FontWeight.w700);
    final notice = widget.notices.first;
    final words = _isArabic ? notice.arabic : notice.english;
    final contacts = [for (final notice in widget.notices) ?notice.contact];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FilterChips<bool>(
          options: [
            FilterOption(value: false, label: PrivacyTexts.english),
            const FilterOption(value: true, label: PrivacyTexts.arabic),
          ],
          selected: _isArabic,
          onSelected: (value) => setState(() => _isArabic = value ?? false),
        ),
        if (contacts.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.medium),
          Text(PrivacyTexts.answersFor, style: strong),
          for (final contact in contacts) ...[
            const SizedBox(height: AppSpacing.tiny),
            SelectableText(
              [contact.legalName, contact.address, contact.email, ?contact.phoneNumber].join('\n'),
              style: styles.bodyMedium,
            ),
          ],
        ],
        const SizedBox(height: AppSpacing.large),
        Directionality(
          textDirection: _isArabic ? TextDirection.rtl : TextDirection.ltr,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(words.title, style: styles.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
              for (final section in words.sections) ...[
                const SizedBox(height: AppSpacing.medium),
                Text(section.title, style: strong),
                const SizedBox(height: AppSpacing.tiny),
                Text(section.text, style: styles.bodyMedium),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
