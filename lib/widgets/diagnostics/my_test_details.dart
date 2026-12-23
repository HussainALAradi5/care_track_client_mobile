import 'package:flutter/material.dart';

import '../../constants/app_spacing.dart';
import '../../constants/texts/test_texts.dart';
import '../../enums/diagnostics/test_order_status.dart';
import '../../enums/diagnostics/test_result_state.dart';
import '../../models/diagnostics/test_order.dart';
import '../../utilities/files/files_of.dart';
import '../../utilities/time/dates.dart';
import '../care/visit/detail_line.dart';
import '../common/display/section_card.dart';
import 'test_result_view.dart';

/// What the patient reads of one test: where it stands, how to prepare, and the result once a doctor reviewed it.
class MyTestDetails extends StatelessWidget {
  const MyTestDetails({super.key, required this.order});

  final TestOrder order;

  @override
  Widget build(BuildContext context) {
    final result = order.resultState == TestResultState.reviewed ? order.latest : null;
    final standing = TestTexts.patientNote(order.status, order.resultState);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: AppSpacing.medium,
      children: [
        if (standing != null) Text(standing, style: Theme.of(context).textTheme.titleMedium),
        if (order.preparation case final preparation? when order.status == TestOrderStatus.ordered)
          SectionCard(title: TestTexts.preparation, icon: Icons.checklist_rounded, children: [Text(preparation)]),
        if (result != null)
          SectionCard(
            title: TestTexts.result,
            icon: Icons.science_rounded,
            children: [TestResultView(result: result, pathOf: patientFilePath(order))],
          ),
        Card(
          child: Padding(
            padding: AppSpacing.card,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DetailLine(label: TestTexts.doctor, value: order.orderedByName),
                DetailLine(label: TestTexts.hospital, value: order.hospitalName),
                DetailLine(label: TestTexts.orderedOn, value: longDate(order.orderedAt)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
