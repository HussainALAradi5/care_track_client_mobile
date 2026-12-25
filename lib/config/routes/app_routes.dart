import 'package:go_router/go_router.dart';

import '../../screens/patient/family_screen.dart';
import '../../constants/route_paths.dart';
import '../../screens/accounting/books_screen.dart';
import '../../screens/accounting/journal_screen.dart';
import '../../screens/accounting/reports_screen.dart';
import '../../screens/auth/sign_in_screen.dart';
import '../../screens/auth/sign_up_screen.dart';
import '../../screens/auth/splash_screen.dart';
import '../../screens/chat/chat_list_screen.dart';
import '../../screens/chat/chat_thread_screen.dart';
import '../../screens/chat/new_conversation_screen.dart';
import '../../screens/facilities/find_hospital_screen.dart';
import '../../screens/facilities/hospitals_near_screen.dart';
import '../../screens/identity/profile_screen.dart';
import '../../screens/notifications/notifications_screen.dart';
import '../../screens/patient/appointments_screen.dart';
import '../../screens/patient/book_screen.dart';
import '../../screens/patient/bookings_screen.dart';
import '../../screens/patient/documents_screen.dart';
import '../../screens/patient/home_screen.dart';
import '../../screens/patient/move_visit_screen.dart';
import '../../screens/patient/payments_screen.dart';
import '../../screens/patient/prescription_screen.dart';
import '../../screens/patient/receipt_screen.dart';
import '../../screens/patient/prescriptions_screen.dart';
import '../../screens/patient/result_screen.dart';
import '../../screens/patient/results_screen.dart';
import '../../screens/patient/visit_screen.dart';
import '../../screens/privacy/my_data_screen.dart';
import '../../screens/privacy/privacy_notice_screen.dart';
import '../../screens/staff/attendance_screen.dart';
import '../../screens/staff/department_screen.dart';
import '../../screens/staff/desk_screen.dart';
import '../../screens/staff/leave_requests_screen.dart';
import '../../screens/staff/leave_screen.dart';
import '../../screens/staff/my_requests_screen.dart';
import '../../screens/staff/payslip_detail_screen.dart';
import '../../screens/staff/payslips_screen.dart';
import '../../screens/staff/queue_screen.dart';
import '../../screens/staff/results_to_review_screen.dart';
import '../../screens/staff/shifts_screen.dart';
import '../../screens/staff/staff_overview_screen.dart';
import '../../screens/staff/staff_requests_screen.dart';
import '../../screens/staff/team_screen.dart';
import '../../screens/staff/test_order_screen.dart';
import '../../screens/staff/visit_screen.dart';
import '../../screens/staff/visits_screen.dart';
import '../../widgets/layout/books_shell.dart';
import '../../widgets/layout/patient_shell.dart';
import '../../widgets/layout/staff_shell.dart';

/// Every screen's path. A function, not a shared list: shell routes own navigator keys, which belong to one router.
List<RouteBase> appRoutes() => [
  // Without a transition, so what it covers is gone at once.
  GoRoute(
    path: RoutePaths.splash,
    pageBuilder: (_, _) => const NoTransitionPage(child: SplashScreen()),
  ),
  GoRoute(path: RoutePaths.signIn, builder: (_, _) => const SignInScreen()),
  GoRoute(path: RoutePaths.signUp, builder: (_, _) => const SignUpScreen()),
  GoRoute(path: RoutePaths.find, builder: (_, _) => const FindHospitalScreen()),
  GoRoute(path: RoutePaths.hospitals, builder: (_, _) => const HospitalsNearScreen()),
  GoRoute(path: RoutePaths.profile, builder: (_, _) => const ProfileScreen()),
  GoRoute(path: RoutePaths.family, builder: (_, _) => const FamilyScreen()),
  GoRoute(path: RoutePaths.privacy, builder: (_, _) => const MyDataScreen()),
  GoRoute(path: RoutePaths.privacyNotice, builder: (_, _) => const PrivacyNoticeScreen()),
  GoRoute(path: RoutePaths.notifications, builder: (_, _) => const NotificationsScreen()),
  GoRoute(path: RoutePaths.chat, builder: (_, _) => const ChatListScreen()),
  GoRoute(path: RoutePaths.chatNew, builder: (_, _) => const NewConversationScreen()),
  GoRoute(
    path: '${RoutePaths.chat}/:conversationId',
    builder: (_, state) => ChatThreadScreen(conversationId: state.pathParameters['conversationId']!),
  ),
  StatefulShellRoute.indexedStack(
    builder: (_, _, shell) => PatientShell(shell: shell),
    branches: [
      StatefulShellBranch(
        routes: [
          GoRoute(path: RoutePaths.home, builder: (_, _) => const HomeScreen()),
          // Nested, so a prescription opened from a notification has the list behind it.
          GoRoute(
            path: RoutePaths.prescriptions,
            builder: (_, _) => const PrescriptionsScreen(),
            routes: [
              GoRoute(
                path: ':prescriptionId',
                builder: (_, state) => PrescriptionScreen(prescriptionId: state.pathParameters['prescriptionId']!),
              ),
            ],
          ),
          GoRoute(
            path: RoutePaths.payments,
            builder: (_, _) => const PaymentsScreen(),
            routes: [
              GoRoute(
                path: ':receiptId',
                builder: (_, state) => ReceiptScreen(receiptId: state.pathParameters['receiptId']!),
              ),
            ],
          ),
          GoRoute(
            path: RoutePaths.results,
            builder: (_, _) => const ResultsScreen(),
            routes: [
              GoRoute(
                path: ':orderId',
                builder: (_, state) => ResultScreen(orderId: state.pathParameters['orderId']!),
              ),
            ],
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [GoRoute(path: RoutePaths.book, builder: (_, _) => const BookScreen())],
      ),
      StatefulShellBranch(
        routes: [GoRoute(path: RoutePaths.requests, builder: (_, _) => const BookingsScreen())],
      ),
      StatefulShellBranch(
        routes: [
          GoRoute(path: RoutePaths.visits, builder: (_, _) => const AppointmentsScreen()),
          GoRoute(
            path: '${RoutePaths.visits}/:appointmentId',
            builder: (_, state) => MyVisitScreen(appointmentId: state.pathParameters['appointmentId']!),
          ),
          GoRoute(
            path: '${RoutePaths.visits}/:appointmentId/move',
            builder: (_, state) => MoveVisitScreen(appointmentId: state.pathParameters['appointmentId']!),
          ),
        ],
      ),
      StatefulShellBranch(
        routes: [GoRoute(path: RoutePaths.documents, builder: (_, _) => const DocumentsScreen())],
      ),
    ],
  ),
  ShellRoute(
    builder: (_, state, child) => StaffShell(location: state.matchedLocation, child: child),
    routes: [
      GoRoute(path: RoutePaths.staff, builder: (_, _) => const StaffOverviewScreen()),
      GoRoute(path: RoutePaths.staffQueue, builder: (_, _) => const QueueScreen()),
      GoRoute(path: RoutePaths.staffDesk, builder: (_, _) => const DeskScreen()),
      GoRoute(path: RoutePaths.staffShifts, builder: (_, _) => const ShiftsScreen()),
      GoRoute(path: RoutePaths.staffVisits, builder: (_, _) => const VisitsScreen()),
      GoRoute(
        path: '${RoutePaths.staffVisits}/:appointmentId',
        builder: (_, state) => VisitScreen(appointmentId: state.pathParameters['appointmentId']!),
      ),
      // Nested, so a test opened from a notification has the list behind it.
      GoRoute(
        path: RoutePaths.staffResults,
        builder: (_, _) => const ResultsToReviewScreen(),
        routes: [
          GoRoute(
            path: ':orderId',
            builder: (_, state) => TestOrderScreen(orderId: state.pathParameters['orderId']!),
          ),
        ],
      ),
      GoRoute(path: RoutePaths.staffRequests, builder: (_, _) => const MyRequestsScreen()),
      GoRoute(
        path: RoutePaths.staffLeave,
        builder: (_, state) => LeaveScreen(sickNoteId: state.uri.queryParameters['sickNote']),
      ),
      GoRoute(path: RoutePaths.staffLeaveRequests, builder: (_, _) => const LeaveRequestsScreen()),
      GoRoute(path: RoutePaths.staffHrRequests, builder: (_, _) => const StaffRequestsScreen()),
      GoRoute(path: RoutePaths.staffAttendance, builder: (_, _) => const AttendanceScreen()),
      GoRoute(path: RoutePaths.staffPayslips, builder: (_, _) => const PayslipsScreen()),
      GoRoute(
        path: '${RoutePaths.staffPayslips}/:payslipId',
        builder: (_, state) => PayslipDetailScreen(payslipId: state.pathParameters['payslipId']!),
      ),
      GoRoute(path: RoutePaths.staffTeam, builder: (_, _) => const TeamScreen()),
      GoRoute(path: RoutePaths.staffDepartment, builder: (_, _) => const DepartmentScreen()),
    ],
  ),
  ShellRoute(
    builder: (_, state, child) => BooksShell(location: state.matchedLocation, child: child),
    routes: [
      GoRoute(path: RoutePaths.books, builder: (_, _) => const BooksScreen()),
      GoRoute(path: RoutePaths.booksJournal, builder: (_, _) => const JournalScreen()),
      GoRoute(path: RoutePaths.booksReports, builder: (_, _) => const ReportsScreen()),
    ],
  ),
];
