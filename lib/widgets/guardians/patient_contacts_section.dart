import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../constants/app_spacing.dart';
import '../../constants/guardian_styles.dart';
import '../../constants/texts/guardian_texts.dart';
import '../../controllers/guardians/patient_contacts_controller.dart';
import '../../models/guardians/next_of_kin.dart';
import '../../models/guardians/patient_contacts.dart';
import '../care/visit/detail_line.dart';
import '../common/display/section_card.dart';
import '../../utilities/text/isolate.dart';
import '../common/feedback/async_body.dart';
import 'child_badge.dart';
import 'visit_hiding_line.dart';

/// Whom to call about the patient of a visit: a child's guardians and the next of kin; and for a child, whether the
/// guardians see the visit.
class PatientContactsSection extends ConsumerWidget {
  const PatientContactsSection({super.key, required this.patientId, required this.appointmentId});

  final String patientId;
  final String appointmentId;

  String _kin(NextOfKin kin) => kin.name == null
      ? GuardianTexts.noNextOfKin
      : '${isolate(kin.name!)} (${isolate(kin.relationship ?? '')}), ${isolate(kin.phoneNumber ?? '')}';

  @override
  Widget build(BuildContext context, WidgetRef ref) => SectionCard(
    title: GuardianTexts.contacts,
    icon: Icons.contact_phone_rounded,
    children: [
      AsyncBody<PatientContacts?>(
        value: ref.watch(patientContactsProvider(patientId)),
        skeletonRows: 1,
        onRetry: () => ref.invalidate(patientContactsProvider(patientId)),
        data: (contacts) => contacts == null
            ? const SizedBox.shrink()
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ChildBadge(birthDate: contacts.birthDate),
                  if (contacts.isChild) ...[
                    const SizedBox(height: AppSpacing.small),
                    if (contacts.guardians.isEmpty) Text(GuardianTexts.noGuardians),
                    for (final g in contacts.guardians)
                      DetailLine(
                        label: GuardianStyles.relationshipLabels[g.relationship]!,
                        value: '${isolate(g.name)}$listSeparator${isolate(g.phoneNumber ?? GuardianTexts.noPhone)}',
                      ),
                  ],
                  DetailLine(label: GuardianTexts.nextOfKin, value: _kin(contacts.nextOfKin)),
                  if (contacts.isChild) VisitHidingLine(appointmentId: appointmentId),
                ],
              ),
      ),
    ],
  );
}
