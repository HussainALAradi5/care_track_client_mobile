import 'package:flutter/material.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/texts/visit_texts.dart';
import '../../../models/care/visit.dart';
import '../../../utilities/time/dates.dart';
import '../../common/display/section_card.dart';
import 'detail_line.dart';
import 'my_room_rows.dart';
import 'visit_treatments.dart';

/// The visit itself: the clinician's room, who is responsible, its times, the finished summary and the treatments.
class VisitSection extends StatelessWidget {
  const VisitSection({super.key, required this.appointmentId, required this.visit});

  final String appointmentId;
  final Visit visit;

  @override
  Widget build(BuildContext context) {
    final session = visit.session;
    return SectionCard(
      title: VisitTexts.section,
      icon: Icons.medical_services_rounded,
      children: [
        const MyRoomRows(),
        if (session == null)
          const Text(VisitTexts.notStarted)
        else ...[
          const SizedBox(height: AppSpacing.small),
          DetailLine(label: VisitTexts.doctor, value: session.responsibleClinicianName),
          if (session.startedAt != null)
            DetailLine(label: VisitTexts.startedAt, value: shortDateTime(session.startedAt!)),
          if (session.completedAt != null)
            DetailLine(label: VisitTexts.endedAt, value: shortDateTime(session.completedAt!)),
          if (session.isFinished) DetailLine(label: VisitTexts.summary, value: session.summary ?? ''),
          const SizedBox(height: AppSpacing.small),
          VisitTreatments(appointmentId: appointmentId, visit: visit, session: session),
        ],
      ],
    );
  }
}
