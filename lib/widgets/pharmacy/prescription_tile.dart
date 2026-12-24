import 'package:flutter/material.dart';

import '../../utilities/text/isolate.dart';
import '../../constants/app_spacing.dart';
import '../../constants/prescription_styles.dart';
import '../../constants/texts/prescription_texts.dart';
import '../../models/pharmacy/prescription.dart';
import '../../utilities/time/dates.dart';
import '../common/status/status_chip.dart';

/// One of the patient's prescriptions in the list: its medicines, who prescribed it where and when, and its status.
class PrescriptionTile extends StatelessWidget {
  const PrescriptionTile({super.key, required this.prescription, required this.onTap});

  final Prescription prescription;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final names = [for (final i in prescription.items) PrescriptionTexts.named(i.medicineName, i.strength)];
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: onTap,
        title: Text(names.join(listSeparator), maxLines: 2, overflow: TextOverflow.ellipsis),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.small,
          children: [
            Text('${prescription.prescriberName} · ${prescription.hospitalName} · ${longDate(prescription.issuedAt)}'),
            StatusChip(status: PrescriptionStyles.status[prescription.status]!),
          ],
        ),
        trailing: const Icon(Icons.chevron_right_rounded),
      ),
    );
  }
}
