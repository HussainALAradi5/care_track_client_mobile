import 'package:flutter/material.dart';

import '../../../constants/app_spacing.dart';
import '../../../constants/texts/history_texts.dart';
import 'history_section.dart';

/// The patient's history on a page of its own, to look at from a form without leaving it.
class PatientHistoryPage extends StatelessWidget {
  const PatientHistoryPage({super.key, required this.patientId});

  final String patientId;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text(HistoryTexts.section)),
    body: ListView(
      padding: AppSpacing.page,
      children: [HistorySection(patientId: patientId)],
    ),
  );
}
