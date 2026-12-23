import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../constants/route_paths.dart';
import '../../constants/texts/prescription_texts.dart';

/// The Overview's way to the patient's prescriptions.
class PrescriptionsLink extends StatelessWidget {
  const PrescriptionsLink({super.key});

  @override
  Widget build(BuildContext context) => Card(
    clipBehavior: Clip.antiAlias,
    child: ListTile(
      onTap: () => context.push(RoutePaths.prescriptions),
      leading: Icon(Icons.medication_rounded, color: Theme.of(context).colorScheme.primary),
      title: const Text(PrescriptionTexts.title),
      subtitle: const Text(PrescriptionTexts.mySubtitle),
      trailing: const Icon(Icons.chevron_right_rounded),
    ),
  );
}
