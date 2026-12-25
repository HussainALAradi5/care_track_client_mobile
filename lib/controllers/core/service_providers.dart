import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../guardians/person_switch.dart';
import '../guardians/acting_controller.dart';
import '../../services/guardians/guardianship_service.dart';
import '../../services/guardians/family_service.dart';
import '../../services/accounting/accounting_service.dart';
import '../../services/facilities/hospital_service.dart';
import '../../services/facilities/public_catalog_service.dart';
import '../../services/identity/sign_up_service.dart';
import '../../services/api/api_client.dart';
import '../../services/auth/auth_service.dart';
import '../../services/auth/token_storage.dart';
import '../../services/billing/payment_service.dart';
import '../../services/care/allergy_service.dart';
import '../../services/care/appointment_service.dart';
import '../../services/care/booking_service.dart';
import '../../services/care/clinical_history_service.dart';
import '../../services/care/takeover_service.dart';
import '../../services/care/visit_reminder_service.dart';
import '../../services/care/visit_service.dart';
import '../../services/identity/enrollment_service.dart';
import '../../services/identity/session_service.dart';
import '../../services/diagnostics/test_order_service.dart';
import '../../services/documents/written_document_service.dart';
import '../../services/identity/staff_hospital_service.dart';
import '../../services/identity/staff_organization_service.dart';
import '../../services/workforce/attendance_service.dart';
import '../../services/workforce/leave_service.dart';
import '../../services/workforce/licence_service.dart';
import '../../services/workforce/payslip_service.dart';
import '../../services/workforce/team_service.dart';
import '../../services/workforce/room_coverage_service.dart';
import '../../services/workforce/shift_service.dart';
import '../../services/workforce/staff_request_service.dart';
import '../../services/pharmacy/prescription_service.dart';
import '../../services/notifications/no_phone_alerts.dart';
import '../../services/notifications/notification_service.dart';
import '../../services/chat/chat_service.dart';
import '../../services/files/device_file_access.dart';
import '../../services/files/stored_file_service.dart';
import '../../interfaces/files/file_access.dart';
import '../../interfaces/notifications/phone_alerts.dart';
import '../../services/privacy/privacy_service.dart';
import '../../services/realtime/stomp_realtime_channel.dart';
import '../../config/app_config.dart';
import '../../interfaces/realtime/realtime_channel.dart';

/// Loaded in main() before the app starts, then overridden in the ProviderScope.
final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('Override sharedPreferencesProvider in main()'),
);

final authServiceProvider = Provider<AuthService>(
  (ref) => AuthService(const FlutterAppAuth(), TokenStorage(const FlutterSecureStorage())),
);

final apiClientProvider = Provider<ApiClient>(
  (ref) => ApiClient(
    ref.watch(authServiceProvider),
    actingFor: () => ref.read(childInCareProvider)?.id,
    onActingRefused: () => ref.read(personSwitchProvider.notifier).refused(),
  ),
);

final sessionServiceProvider = Provider((ref) => SessionService(ref.watch(apiClientProvider)));
final familyServiceProvider = Provider((ref) => FamilyService(ref.watch(apiClientProvider)));
final guardianshipServiceProvider = Provider((ref) => GuardianshipService(ref.watch(apiClientProvider)));
final signUpServiceProvider = Provider((ref) => SignUpService(ref.watch(apiClientProvider)));
final publicCatalogServiceProvider = Provider((ref) => PublicCatalogService(ref.watch(apiClientProvider)));
final hospitalServiceProvider = Provider((ref) => HospitalService(ref.watch(apiClientProvider)));
final enrollmentServiceProvider = Provider((ref) => EnrollmentService(ref.watch(apiClientProvider)));
final bookingServiceProvider = Provider((ref) => BookingService(ref.watch(apiClientProvider)));
final appointmentServiceProvider = Provider((ref) => AppointmentService(ref.watch(apiClientProvider)));
final takeoverServiceProvider = Provider((ref) => TakeoverService(ref.watch(apiClientProvider)));
final visitServiceProvider = Provider((ref) => VisitService(ref.watch(apiClientProvider)));
final clinicalHistoryServiceProvider = Provider((ref) => ClinicalHistoryService(ref.watch(apiClientProvider)));
final allergyServiceProvider = Provider((ref) => AllergyService(ref.watch(apiClientProvider)));
final roomCoverageServiceProvider = Provider((ref) => RoomCoverageService(ref.watch(apiClientProvider)));
final staffHospitalServiceProvider = Provider((ref) => StaffHospitalService(ref.watch(apiClientProvider)));
final licenceServiceProvider = Provider((ref) => LicenceService(ref.watch(apiClientProvider)));
final leaveServiceProvider = Provider((ref) => LeaveService(ref.watch(apiClientProvider)));
final payslipServiceProvider = Provider((ref) => PayslipService(ref.watch(apiClientProvider)));
final teamServiceProvider = Provider((ref) => TeamService(ref.watch(apiClientProvider)));
final attendanceServiceProvider = Provider((ref) => AttendanceService(ref.watch(apiClientProvider)));
final shiftServiceProvider = Provider((ref) => ShiftService(ref.watch(apiClientProvider)));
final staffRequestServiceProvider = Provider((ref) => StaffRequestService(ref.watch(apiClientProvider)));
final notificationServiceProvider = Provider((ref) => NotificationService(ref.watch(apiClientProvider)));
final visitReminderServiceProvider = Provider((ref) => VisitReminderService(ref.watch(apiClientProvider)));

/// None by default; main() gives the ones of a real phone.
final phoneAlertsProvider = Provider<PhoneAlerts>((ref) => const NoPhoneAlerts());
final chatServiceProvider = Provider((ref) => ChatService(ref.watch(apiClientProvider)));
final storedFileServiceProvider = Provider((ref) => StoredFileService(ref.watch(apiClientProvider)));
final fileAccessProvider = Provider<FileAccess>((ref) => const DeviceFileAccess());

final realtimeChannelProvider = Provider<RealtimeChannel>(
  (ref) => StompRealtimeChannel(ref.watch(authServiceProvider), AppConfig.realtimeUrl),
);
final privacyServiceProvider = Provider((ref) => PrivacyService(ref.watch(apiClientProvider)));
final staffOrganizationServiceProvider = Provider((ref) => StaffOrganizationService(ref.watch(apiClientProvider)));
final accountingServiceProvider = Provider((ref) => AccountingService(ref.watch(apiClientProvider)));
final paymentServiceProvider = Provider((ref) => PaymentService(ref.watch(apiClientProvider)));
final prescriptionServiceProvider = Provider((ref) => PrescriptionService(ref.watch(apiClientProvider)));
final testOrderServiceProvider = Provider((ref) => TestOrderService(ref.watch(apiClientProvider)));
final writtenDocumentServiceProvider = Provider((ref) => WrittenDocumentService(ref.watch(apiClientProvider)));
