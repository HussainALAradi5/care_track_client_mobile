import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../guardians/person_chip.dart';
import '../guardians/care_check.dart';
import '../guardians/acting_bar.dart';
import '../../enums/identity/care_state.dart';
import '../../controllers/guardians/acting_controller.dart';
import '../../controllers/auth/auth_controller.dart';
import '../../constants/app_constants.dart';
import '../../constants/texts/common_texts.dart';
import '../../constants/texts/document_texts.dart';
import '../chat/chat_button.dart';
import '../notifications/notification_bell.dart';
import 'account_menu.dart';
import 'hospital_switcher.dart';

/// Signed-in frame: hospital switcher and account menu on top, whom the screens are for, five tabs at the bottom.
/// Somebody whose birth date is missing or who is too young gets the check instead.
class PatientShell extends ConsumerWidget {
  const PatientShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final child = ref.watch(childInCareProvider);
    final isReady = ref.watch(authControllerProvider.select((auth) => auth.value?.careState == CareState.ready));
    const actions = [ChatButton(), NotificationBell(), AccountMenu()];
    if (child == null && !isReady) {
      return Scaffold(
        appBar: AppBar(title: const Text(AppConstants.appName), actions: actions),
        body: const CareCheck(),
      );
    }
    return Scaffold(
      appBar: AppBar(title: const HospitalSwitcher(), actions: actions),
      body: Column(
        children: [
          const ActingBar(),
          const PersonChip(),
          Expanded(child: shell),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: shell.currentIndex,
        onDestinationSelected: (i) => shell.goBranch(i, initialLocation: i == shell.currentIndex),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.space_dashboard_outlined),
            selectedIcon: Icon(Icons.space_dashboard_rounded),
            label: CommonTexts.navHome,
          ),
          NavigationDestination(
            icon: Icon(Icons.event_available_outlined),
            selectedIcon: Icon(Icons.event_available_rounded),
            label: CommonTexts.navBook,
          ),
          NavigationDestination(
            icon: Icon(Icons.pending_actions_outlined),
            selectedIcon: Icon(Icons.pending_actions_rounded),
            label: CommonTexts.navRequests,
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month_rounded),
            label: CommonTexts.navVisits,
          ),
          NavigationDestination(
            icon: Icon(Icons.folder_open_outlined),
            selectedIcon: Icon(Icons.folder_rounded),
            label: DocumentTexts.navDocuments,
          ),
        ],
      ),
    );
  }
}
