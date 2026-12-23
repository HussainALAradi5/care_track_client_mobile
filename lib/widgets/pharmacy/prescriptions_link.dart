import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../constants/route_paths.dart';
import '../../constants/texts/prescription_texts.dart';
import '../common/display/link_card.dart';

/// The Overview's way to the patient's prescriptions.
class PrescriptionsLink extends StatelessWidget {
  const PrescriptionsLink({super.key});

  @override
  Widget build(BuildContext context) => LinkCard(
    icon: Icons.medication_rounded,
    title: PrescriptionTexts.title,
    subtitle: PrescriptionTexts.mySubtitle,
    onTap: () => context.push(RoutePaths.prescriptions),
  );
}
