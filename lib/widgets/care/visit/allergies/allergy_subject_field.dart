import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../constants/allergy_rules.dart';
import '../../../../constants/texts/allergy_texts.dart';
import '../../../../controllers/care/allergy_subject_search.dart';
import '../../../../enums/care/allergy_kind.dart';
import '../../../../models/ui/search_option.dart';
import '../../../common/inputs/long_text_field.dart';
import '../../../common/inputs/search_select_field.dart';

/// What the patient is allergic to: picked from the hospital's list, or written when it is not a medicine.
class AllergySubjectField extends ConsumerWidget {
  const AllergySubjectField({
    super.key,
    required this.kind,
    required this.subject,
    required this.name,
    required this.onSubject,
    required this.onName,
  });

  final AllergyKind kind;
  final SearchOption? subject;
  final TextEditingController name;
  final ValueChanged<SearchOption?> onSubject;
  final ValueChanged<String> onName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (kind != AllergyKind.written) {
      return SearchSelectField(
        label: AllergyTexts.kinds[kind]!,
        placeholder: AllergyTexts.choose[kind]!,
        icon: Icons.search_rounded,
        value: subject,
        load: ref.watch(allergySubjectSearchProvider(kind)),
        onChanged: onSubject,
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LongTextField(
          controller: name,
          label: AllergyTexts.name,
          maxLength: AllergyRules.nameMax,
          minLines: 1,
          maxLines: 2,
          onChanged: onName,
        ),
        Text(AllergyTexts.writtenHint, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
