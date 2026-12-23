import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../constants/texts/allergy_texts.dart';
import '../../../../controllers/care/my_allergies_controller.dart';
import '../../../common/display/section_card.dart';
import 'allergy_body.dart';
import 'allergy_list.dart';

/// The patient reads their own allergies; only staff change them.
class MyAllergies extends ConsumerWidget {
  const MyAllergies({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => SectionCard(
    title: AllergyTexts.title,
    icon: Icons.warning_amber_rounded,
    children: [
      AllergyBody(
        value: ref.watch(myAllergiesProvider),
        onRetry: () => ref.invalidate(myAllergiesProvider),
        data: (overview) => AllergyList(overview: overview, notAskedHint: AllergyTexts.notAskedMine),
      ),
    ],
  );
}
