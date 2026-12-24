import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/licence_styles.dart';
import '../../../constants/texts/licence_texts.dart';
import '../../../controllers/workforce/my_licences_controller.dart';
import '../../../enums/identity/user_type.dart';
import '../../../models/workforce/licence.dart';
import '../../../utilities/time/dates.dart';
import '../../care/visit/detail_line.dart';
import '../../common/display/section_card.dart';
import '../../common/feedback/async_body.dart';
import '../../common/status/status_chip.dart';

/// The person's own licence, to read. Nothing for somebody whose job needs none.
class LicenceSection extends ConsumerWidget {
  const LicenceSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(needsLicenceProvider)) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.medium),
      child: SectionCard(
        title: LicenceTexts.title,
        icon: Icons.verified_outlined,
        hint: LicenceTexts.askHr,
        children: [
          AsyncBody<List<({String place, Licence licence})>>(
            value: ref.watch(myLicencesProvider),
            skeletonRows: 1,
            onRetry: () => ref.invalidate(myLicencesProvider),
            data: (licences) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (:place, :licence) in licences) ...[
                  // Each Organization keeps its own copy.
                  if (licences.length > 1) Text(place, style: Theme.of(context).textTheme.titleSmall),
                  _LicenceDetails(licence),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LicenceDetails extends StatelessWidget {
  const _LicenceDetails(this.licence);

  final Licence licence;

  @override
  Widget build(BuildContext context) {
    final Licence(:number, :issuedOn, :expiresOn) = licence;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: StatusChip(status: licenceStyles[licence.state]!),
        ),
        const SizedBox(height: AppSpacing.small),
        if (number == null) const Text(LicenceTexts.none) else DetailLine(label: LicenceTexts.number, value: number),
        if (issuedOn != null) DetailLine(label: LicenceTexts.issuedOn, value: calendarDay(issuedOn)),
        if (expiresOn != null) DetailLine(label: LicenceTexts.expiresOn, value: calendarDay(expiresOn)),
        if (number != null && licence.userType == UserType.doctor)
          Text(licence.mayPrescribeSemiControlled ? LicenceTexts.mayPrescribe : LicenceTexts.mayNotPrescribe),
      ],
    );
  }
}
