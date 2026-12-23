import 'package:flutter/material.dart';

import '../../../../constants/allergy_styles.dart';
import '../../../../constants/app_spacing.dart';
import '../../../../constants/texts/allergy_texts.dart';
import '../../../../enums/care/allergy_state.dart';
import '../../../../models/care/allergy.dart';
import '../../../../models/care/allergy_overview.dart';
import '../../../../utilities/time/dates.dart';
import 'allergy_card.dart';
import 'allergy_notice.dart';

/// Whether anybody asked, then every allergy, as the care team and the patient both read them.
class AllergyList extends StatelessWidget {
  const AllergyList({super.key, required this.overview, this.onClose, this.notAskedHint});

  final AllergyOverview overview;

  /// Null where the list can only be read.
  final ValueChanged<Allergy>? onClose;

  /// What the reader can do when nobody has asked.
  final String? notAskedHint;

  @override
  Widget build(BuildContext context) {
    final confirmedAt = overview.confirmedAt;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.small,
      children: [
        if (overview.state != AllergyState.recorded)
          AllergyNotice(
            status: AllergyStyles.overview(overview),
            lines: [
              if (overview.state == AllergyState.notAsked) ?notAskedHint,
              if (confirmedAt != null) AllergyTexts.confirmedBy(overview.confirmedByName ?? '', longDate(confirmedAt)),
            ],
          ),
        for (final allergy in overview.allergies)
          AllergyCard(
            key: ValueKey(allergy.id),
            allergy: allergy,
            onClose: onClose == null ? null : () => onClose!(allergy),
          ),
      ],
    );
  }
}
