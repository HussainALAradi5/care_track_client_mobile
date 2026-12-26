import 'package:flutter/material.dart';

import '../../constants/app_spacing.dart';
import '../../constants/texts/profile_texts.dart';
import '../../widgets/identity/profile/licence_section.dart';
import '../../widgets/identity/profile/own_name_section.dart';
import '../../widgets/identity/profile/places_section.dart';
import '../../widgets/identity/profile/preferences_section.dart';
import '../../widgets/identity/profile/privacy_section.dart';
import '../../widgets/identity/profile/profile_header.dart';
import '../../widgets/identity/profile/security_section.dart';
import '../../widgets/notifications/preferences/notification_preferences_section.dart';

/// The signed-in person's own account, where they belong, and their preferences.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(ProfileTexts.title)),
    body: ListView(
      padding: AppSpacing.page,
      children: [
        Text(ProfileTexts.subtitle),
        const SizedBox(height: AppSpacing.medium),
        const ProfileHeader(),
        const SizedBox(height: AppSpacing.medium),
        const OwnNameSection(),
        const LicenceSection(),
        const PlacesSection(),
        const SizedBox(height: AppSpacing.medium),
        const PreferencesSection(),
        const SizedBox(height: AppSpacing.medium),
        const NotificationPreferencesSection(),
        const SizedBox(height: AppSpacing.medium),
        const SecuritySection(),
        const SizedBox(height: AppSpacing.medium),
        const PrivacySection(),
      ],
    ),
  );
}
