import 'package:flutter/material.dart';

import '../../constants/app_spacing.dart';
import '../../constants/test_styles.dart';
import '../../constants/texts/test_texts.dart';
import '../../enums/diagnostics/test_order_status.dart';
import '../../models/diagnostics/test_order.dart';
import '../../utilities/time/dates.dart';
import '../common/status/status_chip.dart';

/// One of the patient's tests in the list: who ordered it where and when, where it stands, and how to prepare.
class MyTestTile extends StatelessWidget {
  const MyTestTile({super.key, required this.order, required this.onTap});

  final TestOrder order;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Card(
    clipBehavior: Clip.antiAlias,
    child: ListTile(
      onTap: onTap,
      title: Text(order.testName),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: AppSpacing.small,
        children: [
          Text('${order.orderedByName} · ${order.hospitalName} · ${longDate(order.orderedAt)}'),
          if (order.preparation case final preparation? when order.status == TestOrderStatus.ordered)
            Text(TestTexts.preparationLine(preparation)),
          StatusChip(status: TestStyles.forPatient(order)),
        ],
      ),
      trailing: const Icon(Icons.chevron_right_rounded),
    ),
  );
}
