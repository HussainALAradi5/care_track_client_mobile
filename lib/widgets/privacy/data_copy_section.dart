import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_spacing.dart';
import '../../constants/texts/privacy_texts.dart';
import '../../controllers/privacy/data_copy_saver.dart';
import '../../enums/ui/button_variant.dart';
import '../common/buttons/app_button.dart';
import '../common/display/section_card.dart';
import '../common/feedback/app_snack.dart';

/// The person's copy of their data, one for each hospital they are a patient of.
class DataCopySection extends ConsumerWidget {
  const DataCopySection({super.key, required this.hospitals});

  final List<({String id, String name})> hospitals;

  Future<void> _save(BuildContext context, WidgetRef ref, String hospitalId) async {
    final isSaved = await ref.read(dataCopySaverProvider).save(hospitalId);
    if (isSaved && context.mounted) AppSnack.success(context, PrivacyTexts.saved);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) => SectionCard(
    icon: Icons.download_rounded,
    title: PrivacyTexts.copyTitle,
    hint: hospitals.isEmpty ? PrivacyTexts.notPatient : PrivacyTexts.copyBody,
    children: [
      for (final hospital in hospitals)
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.small),
          child: Row(
            children: [
              Expanded(child: Text(hospital.name)),
              const SizedBox(width: AppSpacing.small),
              AppButton(
                key: ValueKey(hospital.id),
                label: PrivacyTexts.save,
                icon: Icons.download_rounded,
                variant: ButtonVariant.tonal,
                onPressed: () => _save(context, ref, hospital.id),
              ),
            ],
          ),
        ),
    ],
  );
}
