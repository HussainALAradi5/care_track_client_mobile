import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../constants/route_paths.dart';
import '../../constants/texts/test_texts.dart';
import '../common/display/link_card.dart';

/// The Overview's way to the patient's tests and results.
class MyTestsLink extends StatelessWidget {
  const MyTestsLink({super.key});

  @override
  Widget build(BuildContext context) => LinkCard(
    icon: Icons.science_rounded,
    title: TestTexts.myTitle,
    subtitle: TestTexts.mySubtitle,
    onTap: () => context.push(RoutePaths.results),
  );
}
