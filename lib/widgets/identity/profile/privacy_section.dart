import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../constants/route_paths.dart';
import '../../../constants/texts/privacy_texts.dart';
import '../../../enums/ui/button_variant.dart';
import '../../common/buttons/app_button.dart';
import '../../common/display/section_card.dart';

/// The way to My data.
class PrivacySection extends StatelessWidget {
  const PrivacySection({super.key});

  @override
  Widget build(BuildContext context) => SectionCard(
    title: PrivacyTexts.profileTitle,
    hint: PrivacyTexts.profileBody,
    children: [
      Align(
        alignment: AlignmentDirectional.centerStart,
        child: AppButton(
          label: PrivacyTexts.title,
          icon: Icons.verified_user_outlined,
          variant: ButtonVariant.outlined,
          // Not awaited: the button would stay busy until the screen closes.
          onPressed: () async {
            context.push(RoutePaths.privacy);
          },
        ),
      ),
    ],
  );
}
