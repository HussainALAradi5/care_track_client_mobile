import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../controllers/guardians/visit_hiding_controller.dart';
import '../../controllers/guardians/patient_contacts_controller.dart';
import '../../widgets/guardians/patient_contacts_section.dart';
import '../../constants/app_spacing.dart';
import '../../constants/permission_codes.dart';
import '../../constants/texts/visit_texts.dart';
import '../../controllers/care/family_history_controller.dart';
import '../../controllers/care/medical_history_controller.dart';
import '../../controllers/care/patient_allergies_controller.dart';
import '../../controllers/care/visit_controller.dart';
import '../../controllers/care/visit_treatments_controller.dart';
import '../../controllers/diagnostics/visit_tests_controller.dart';
import '../../controllers/documents/visit_documents_controller.dart';
import '../../controllers/pharmacy/visit_prescriptions_controller.dart';
import '../../controllers/workforce/my_rooms_controller.dart';
import '../../enums/care/appointment_status.dart';
import '../../models/care/visit.dart';
import '../../widgets/care/visit/allergies/allergy_line.dart';
import '../../widgets/care/visit/documents_section.dart';
import '../../widgets/care/visit/history_section.dart';
import '../../widgets/care/visit/takeover_notice.dart';
import '../../widgets/care/visit/visit_action_bar.dart';
import '../../widgets/care/visit/visit_header.dart';
import '../../widgets/care/visit/visit_section.dart';
import '../../widgets/common/feedback/app_snack.dart';
import '../../widgets/common/feedback/async_body.dart';
import '../../widgets/diagnostics/tests_section.dart';
import '../../widgets/layout/staff_page.dart';
import '../../widgets/pharmacy/prescriptions_section.dart';

const _arrived = {AppointmentStatus.checkedIn, AppointmentStatus.inProgress, AppointmentStatus.completed};

/// One visit from entering the room to the finished summary: header, allergies, whom to call, Visit, History, Documents, Tests and
/// Prescriptions on one page, and the current step's main action fixed at the bottom.
class VisitScreen extends ConsumerWidget {
  const VisitScreen({super.key, required this.appointmentId});

  final String appointmentId;

  /// Reads everything again; what is shown stays when that fails.
  Future<void> _refresh(BuildContext context, WidgetRef ref) async {
    ref.invalidate(myRoomsProvider);
    ref.invalidate(visitTreatmentsProvider);
    ref.invalidate(patientAllergiesProvider);
    ref.invalidate(patientContactsProvider);
    ref.invalidate(visitHidingProvider);
    ref.invalidate(medicalHistoryProvider);
    ref.invalidate(familyHistoryProvider);
    ref.invalidate(visitDocumentsProvider(appointmentId));
    ref.invalidate(visitTestsProvider);
    ref.invalidate(visitPrescriptionsProvider);
    ref.invalidate(visitProvider(appointmentId));
    try {
      await ref.read(visitProvider(appointmentId).future);
    } catch (error) {
      if (context.mounted) AppSnack.error(context, error);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final visit = ref.watch(visitProvider(appointmentId));
    final loaded = visit.value;
    // Its own messenger, so a snack floats above the main action instead of covering it.
    return ScaffoldMessenger(
      child: Scaffold(
        bottomNavigationBar: loaded == null ? null : VisitActionBar(appointmentId: appointmentId, visit: loaded),
        body: Builder(
          builder: (context) => StaffPage(
            title: VisitTexts.title,
            permission: PermissionCodes.clinicalHistoryWrite,
            onRefresh: () => _refresh(context, ref),
            children: [
              AsyncBody<Visit?>(
                value: visit,
                onRetry: () => ref.invalidate(visitProvider(appointmentId)),
                data: (v) => v == null
                    ? const SizedBox.shrink()
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          VisitHeader(visit: v),
                          const SizedBox(height: AppSpacing.medium),
                          AllergyLine(patientId: v.patientId),
                          const SizedBox(height: AppSpacing.medium),
                          PatientContactsSection(patientId: v.patientId, appointmentId: appointmentId),
                          const SizedBox(height: AppSpacing.medium),
                          TakeoverNotice(appointmentId: appointmentId),
                          VisitSection(appointmentId: appointmentId, visit: v),
                          const SizedBox(height: AppSpacing.medium),
                          HistorySection(patientId: v.patientId),
                          const SizedBox(height: AppSpacing.medium),
                          DocumentsSection(appointmentId: appointmentId, arrived: _arrived.contains(v.status)),
                          const SizedBox(height: AppSpacing.medium),
                          TestsSection(appointmentId: appointmentId, visit: v),
                          const SizedBox(height: AppSpacing.medium),
                          PrescriptionsSection(appointmentId: appointmentId, visit: v),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
