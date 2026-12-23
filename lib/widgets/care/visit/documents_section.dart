import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/texts/document_texts.dart';
import '../../../controllers/care/visit_hospital_provider.dart';
import '../../../controllers/documents/visit_documents_controller.dart';
import '../../common/display/section_card.dart';
import '../../common/feedback/async_body.dart';
import '../../documents/document_sheet.dart';
import '../../documents/document_tile.dart';

/// The documents written for the visit; tap one to read it (writing happens on the web).
class DocumentsSection extends ConsumerWidget {
  const DocumentsSection({super.key, required this.appointmentId, required this.arrived});

  final String appointmentId;

  /// Documents exist only once the patient has arrived.
  final bool arrived;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hospitalId = ref.watch(visitHospitalIdProvider);
    return SectionCard(
      title: DocumentTexts.navDocuments,
      hint: DocumentTexts.visitDocuments,
      icon: Icons.folder_open_rounded,
      children: [
        if (!arrived || hospitalId == null)
          const Text(DocumentTexts.notArrived)
        else
          AsyncBody(
            value: ref.watch(visitDocumentsProvider(appointmentId)),
            skeletonRows: 1,
            onRetry: () => ref.invalidate(visitDocumentsProvider(appointmentId)),
            data: (documents) => Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (documents.isEmpty) const Text(DocumentTexts.noDocuments),
                for (final d in documents)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.small),
                    child: DocumentTile(
                      document: d,
                      onTap: () => showDocumentSheet(
                        context,
                        visitDocumentProvider((hospitalId: hospitalId, appointmentId: appointmentId, documentId: d.id)),
                      ),
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}
