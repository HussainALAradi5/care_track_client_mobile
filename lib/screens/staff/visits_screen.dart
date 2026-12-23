import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../constants/permission_codes.dart';
import '../../constants/route_paths.dart';
import '../../constants/status_styles.dart';
import '../../constants/texts/document_texts.dart';
import '../../controllers/care/my_visits_controller.dart';
import '../../models/care/appointment.dart';
import '../../widgets/common/feedback/paged_list.dart';
import '../../widgets/common/status/status_chip.dart';
import '../../widgets/layout/staff_page.dart';
import '../../widgets/care/visit_place.dart';

/// The clinician's own visits; tap one to open it: the visit, the patient's history and its documents.
class VisitsScreen extends ConsumerWidget {
  const VisitsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final controller = ref.read(myVisitsProvider.notifier);
    final time = DateFormat.MMMEd().add_Hm();
    return StaffPage(
      title: DocumentTexts.visitsTitle,
      subtitle: DocumentTexts.visitsSubtitle,
      permission: PermissionCodes.clinicalHistoryWrite,
      onRefresh: controller.refresh,
      children: [
        PagedList<Appointment>(
          value: ref.watch(myVisitsProvider),
          idOf: (a) => a.id,
          emptyIcon: Icons.medical_services_outlined,
          emptyTitle: DocumentTexts.visitsEmpty,
          emptyHint: DocumentTexts.visitsEmptyHint,
          onRetry: controller.refresh,
          onLoadMore: controller.loadMore,
          itemBuilder: (a) => Card.outlined(
            margin: EdgeInsets.zero,
            child: ListTile(
              onTap: () => context.push(RoutePaths.staffVisit(a.id)),
              title: Text(a.patientName, maxLines: 1, overflow: TextOverflow.ellipsis),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(time.format(a.startsAt)),
                  const SizedBox(height: 6),
                  VisitPlace(appointment: a),
                ],
              ),
              trailing: StatusChip(status: StatusStyles.appointment[a.status]!),
            ),
          ),
        ),
      ],
    );
  }
}
